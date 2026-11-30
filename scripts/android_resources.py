"""Preserve Android resource IDs while adapting the pinned upstream APK."""
import struct

from music_caller_config import DEBUG_PACKAGE, RELEASE_PACKAGE

U32 = 0xffffffff
OLD_PACKAGE = 'org.cromite.cromite'
PACKAGE = 'com.ninepointnine.browser'
UPSTREAM_VERSION_NAME = '138.0.7204.184'
UPSTREAM_VERSION_CODE = 720418400
VERSION_NAME = UPSTREAM_VERSION_NAME + '-03.5'
VERSION_CODE = UPSTREAM_VERSION_CODE + 5
ANDROID = 'http://schemas.android.com/apk/res/android'
AUTOMOTIVE_TOOLBAR_LAYOUTS = frozenset({
    'res/layout/automotive_layout_with_vertical_back_button_toolbar.xml',
    'res/layout/automotive_layout_with_horizontal_back_button_toolbar.xml',
})

def chunks(data, start):
    off = start
    while off < len(data):
        kind, header, size = struct.unpack_from('<HHI', data, off)
        if size < header or off + size > len(data): raise ValueError('Invalid resource chunk')
        yield kind, data[off:off + size]
        off += size
    assert off == len(data)

def read_length(data, pos, utf8):
    if utf8:
        value = data[pos]
        return (((value & 127) << 8) | data[pos + 1], pos + 2) if value & 128 else (value, pos + 1)
    value = struct.unpack_from('<H', data, pos)[0]
    return (((value & 32767) << 16) | struct.unpack_from('<H', data, pos + 2)[0], pos + 4) if value & 32768 else (value, pos + 2)

class StringPool:
    def __init__(self, data):
        _, header, _ = struct.unpack_from('<HHI', data)
        count, style_count, self.flags, start, styles_start = struct.unpack_from('<5I', data, 8)
        self.values = []
        utf8 = bool(self.flags & 256)
        for index in range(count):
            pos = start + struct.unpack_from('<I', data, header + 4 * index)[0]
            length, pos = read_length(data, pos, utf8)
            if utf8: length, pos = read_length(data, pos, True)
            self.values.append(data[pos:pos + length * (1 if utf8 else 2)].decode('utf-8' if utf8 else 'utf-16le', errors='surrogatepass'))
        self.style_offsets = data[header + count * 4:header + (count + style_count) * 4]
        self.styles = data[styles_start:] if styles_start else b''
    def index(self, value):
        try: return self.values.index(value)
        except ValueError:
            self.values.append(value)
            return len(self.values) - 1
    def build(self):
        offsets = []
        payload = bytearray()
        for value in self.values:
            offsets.append(len(payload))
            encoded = value.encode('utf-16le', errors='surrogatepass')
            length = len(encoded) // 2
            payload.extend(struct.pack('<H', length) if length < 32768 else struct.pack('<HH', (length >> 16) | 32768, length & 65535))
            payload.extend(encoded + b'\x00\x00')
        while len(payload) % 4: payload.append(0)
        start = 28 + 4 * len(offsets) + len(self.style_offsets)
        styles_start = start + len(payload) if self.styles else 0
        size = start + len(payload) + len(self.styles)
        return struct.pack('<HHI5I', 1, 28, size, len(offsets), len(self.style_offsets) // 4, self.flags & ~257, start, styles_start) + struct.pack('<' + 'I' * len(offsets), *offsets) + self.style_offsets + payload + self.styles

def adapt_manifest_version(part, pool, version_name, version_code):
    node_header = struct.unpack_from('<H', part, 2)[0]
    _, tag, start, size, count = struct.unpack_from('<II3H', part, node_header)
    if pool.values[tag] != 'manifest':
        return part
    if size != 20:
        raise ValueError('Unexpected manifest attribute size')
    updated = bytearray(part)
    seen = set()
    for index in range(count):
        offset = node_header + start + index * size
        ns, name, raw, _, _, kind, value = struct.unpack_from('<IIIHBBI', part, offset)
        if ns == U32 or pool.values[ns] != ANDROID:
            continue
        key = pool.values[name]
        if key == 'versionCode':
            if kind not in (16, 17) or value != UPSTREAM_VERSION_CODE:
                raise ValueError('Unexpected upstream versionCode')
            struct.pack_into('<I', updated, offset + 8, version_code if raw != U32 else U32)
            struct.pack_into('<I', updated, offset + 16, VERSION_CODE)
            seen.add(key)
        elif key == 'versionName':
            if kind != 3 or pool.values[value] != UPSTREAM_VERSION_NAME:
                raise ValueError('Unexpected upstream versionName')
            struct.pack_into('<I', updated, offset + 8, version_name if raw != U32 else U32)
            struct.pack_into('<I', updated, offset + 16, version_name)
            seen.add(key)
    if seen != {'versionCode', 'versionName'}:
        raise ValueError('Missing upstream version attributes')
    return bytes(updated)


def adapt_manifest(data):
    parts = list(chunks(data, 8))
    pool = StringPool(next(part for kind, part in parts if kind == 1))
    for index, text in enumerate(pool.values):
        pool.values[index] = text.replace(OLD_PACKAGE, PACKAGE)
        if text == 'Cromite': pool.values[index] = '03浏览器'
    resource_map = bytearray(next(part for kind, part in parts if kind == 0x180))
    android_index = pool.index(ANDROID)
    version_name = pool.index(VERSION_NAME)
    version_code = pool.index(str(VERSION_CODE))
    resource_ids = {'name': 0x01010003, 'exported': 0x01010010, 'theme': 0x01010000, 'label': 0x01010001,
                    'process': 0x01010011, 'taskAffinity': 0x01010012}
    for name, resource_id in resource_ids.items():
        index = pool.index(name)
        while len(resource_map) < 8 + (index + 1) * 4: resource_map.extend(b'\x00' * 4)
        struct.pack_into('<I', resource_map, 8 + index * 4, resource_id)
    struct.pack_into('<I', resource_map, 4, len(resource_map))
    def attribute(name, value, value_type=3):
        key = pool.index(name)
        typed = pool.index(value) if value_type == 3 else value
        raw = typed if value_type == 3 else U32
        return struct.pack('<IIIHBBI', android_index, key, raw, 8, 0, value_type, typed)
    def start(name, attributes=()):
        attributes = sorted(attributes, key=lambda item: resource_ids[pool.values[struct.unpack_from('<I', item, 4)[0]]])
        attributes = b''.join(attributes)
        return struct.pack('<HHIII', 0x102, 16, 36 + len(attributes), 1, U32) + struct.pack('<II6H', U32, pool.index(name), 20, 20, len(attributes) // 20, 0, 0, 0) + attributes
    def end(name):
        return struct.pack('<HHIIIII', 0x103, 16, 24, 1, U32, U32, pool.index(name))
    extra = start('activity', [attribute('name', PACKAGE + '.CredentialRequestActivity'), attribute('exported', U32, 0x12), attribute('theme', 16974401, 1), attribute('label', '凭据交接')])
    extra += start('intent-filter') + start('action', [attribute('name', PACKAGE + '.action.REQUEST_SITE_CREDENTIAL')]) + end('action')
    extra += start('category', [attribute('name', 'android.intent.category.DEFAULT')]) + end('category') + end('intent-filter') + end('activity')
    # A command-only component: Theme.NoDisplay and finish in onCreate, never a waiting surface.
    extra += start('activity', [attribute('name', PACKAGE + '.CredentialLoginLaunchActivity'), attribute('exported', U32, 0x12), attribute('theme', 16973909, 1), attribute('label', '浏览器登录')]) + end('activity')
    extra += start('activity', [
        attribute('name', PACKAGE + '.CredentialVerificationActivity'), attribute('exported', 0, 0x12),
        attribute('theme', 16974401, 1), attribute('label', '站点安全验证'),
        attribute('process', ':site_verification'), attribute('taskAffinity', PACKAGE + '.verification'),
    ]) + end('activity')
    music_queries = b''.join(start('package', [attribute('name', name)]) + end('package')
                             for name in (DEBUG_PACKAGE, RELEASE_PACKAGE))
    queries = start('queries') + music_queries + end('queries')
    has_queries = any(kind == 0x103 and pool.values[struct.unpack_from('<I', part, 20)[0]] == 'queries' for kind, part in parts)
    result = []
    inserted = False
    for kind, part in parts:
        if kind == 1: result.append(pool.build())
        elif kind == 0x180: result.append(bytes(resource_map))
        elif kind == 0x102:
            tag = pool.values[struct.unpack_from('<I', part, 20)[0]]
            if tag == 'application' and not has_queries:
                result.append(queries)
            result.append(adapt_manifest_version(part, pool, version_name, version_code))
        else:
            if kind == 0x103 and pool.values[struct.unpack_from('<I', part, 20)[0]] == 'queries':
                result.append(music_queries)
            if kind == 0x103 and pool.values[struct.unpack_from('<I', part, 20)[0]] == 'application':
                result.append(extra)
                inserted = True
            result.append(part)
    assert inserted
    payload = b''.join(result)
    return struct.pack('<HHI', 3, 8, 8 + len(payload)) + payload

def adapt_resources(data):
    kind, header, _ = struct.unpack_from('<HHI', data)
    assert kind == 2
    out = []
    for kind, part in chunks(data, header):
        if kind == 1:
            pool = StringPool(part)
            if any(OLD_PACKAGE in value for value in pool.values):
                pool.values = [value.replace(OLD_PACKAGE, PACKAGE) for value in pool.values]
                part = pool.build()
        elif kind == 0x200:
            part = bytearray(part)
            package_name = part[12:268].decode('utf-16le').split('\x00')[0]
            if package_name == OLD_PACKAGE:
                encoded = PACKAGE.encode('utf-16le')
                part[12:268] = encoded + bytes(256 - len(encoded))
            part = bytes(part)
        out.append(part)
    payload = b''.join(out)
    head = bytearray(data[:header])
    struct.pack_into('<I', head, 4, header + len(payload))
    return bytes(head) + payload

def adapt_layout(name, data):
    """Keep the automotive back toolbar object, but hide it before first layout."""
    if name not in AUTOMOTIVE_TOOLBAR_LAYOUTS:
        return data
    kind, header, size = struct.unpack_from('<HHI', data)
    if kind != 3 or header != 8 or size != len(data):
        raise ValueError('Invalid binary layout: ' + name)
    parts = list(chunks(data, header))
    pool = StringPool(next(part for kind, part in parts if kind == 1))
    resource_map = bytearray(next(part for kind, part in parts if kind == 0x180))
    def resource_id(attribute):
        key = struct.unpack_from('<I', attribute, 4)[0]
        offset = 8 + key * 4
        return struct.unpack_from('<I', resource_map, offset)[0] if offset + 4 <= len(resource_map) else 0
    visibility_key = pool.index('visibility')
    while len(resource_map) < 8 + (visibility_key + 1) * 4:
        resource_map.extend(b'\x00' * 4)
    existing_id = struct.unpack_from('<I', resource_map, 8 + visibility_key * 4)[0]
    if existing_id not in (0, 0x010100dc):
        raise ValueError('Unexpected visibility resource ID: ' + name)
    struct.pack_into('<I', resource_map, 8 + visibility_key * 4, 0x010100dc)
    struct.pack_into('<I', resource_map, 4, len(resource_map))
    result = []
    matched = 0
    for kind, part in parts:
        if kind == 1:
            part = pool.build()
        elif kind == 0x180:
            part = bytes(resource_map)
        elif kind == 0x102:
            node_header = struct.unpack_from('<H', part, 2)[0]
            _, tag, attr_start, attr_size, attr_count, id_index, class_index, style_index = struct.unpack_from('<II6H', part, node_header)
            if attr_size != 20:
                raise ValueError('Unexpected layout attribute size: ' + name)
            start = node_header + attr_start
            attributes = [part[start + i * attr_size:start + (i + 1) * attr_size] for i in range(attr_count)]
            target = any(resource_id(a) == 0x010100d0 and a[15] == 1 and struct.unpack_from('<I', a, 16)[0] == 0x7f010143 for a in attributes)
            if target:
                if pool.values[tag] != 'androidx.appcompat.widget.Toolbar':
                    raise ValueError('Unexpected automotive back toolbar tag: ' + name)
                matched += 1
                dimensions = {resource_id(a): a for a in attributes if resource_id(a) in (0x010100f4, 0x010100f5)}
                if len(dimensions) != 2:
                    raise ValueError('Missing automotive toolbar dimensions: ' + name)
                # Compiled upstream XML omits namespaces; retain that representation.
                namespace = struct.unpack_from('<I', dimensions[0x010100f4])[0]
                replacements = {0x010100dc: (0x10, 2), 0x010100f4: (5, 1), 0x010100f5: (5, 1)}
                updated = []
                has_visibility = False
                for index, attribute in enumerate(attributes, 1):
                    attr_id = resource_id(attribute)
                    if attr_id in replacements:
                        value_type, value = replacements[attr_id]
                        attribute = bytearray(attribute)
                        struct.pack_into('<IHBBI', attribute, 8, U32, 8, 0, value_type, value)
                        attribute = bytes(attribute)
                        has_visibility |= attr_id == 0x010100dc
                    updated.append((index, attribute))
                if not has_visibility:
                    updated.append((0, struct.pack('<IIIHBBI', namespace, visibility_key, U32, 8, 0, 0x10, 2)))
                updated.sort(key=lambda item: resource_id(item[1]))
                # Special indices are 1-based positions, not resource or string IDs.
                positions = {old_index: index for index, (old_index, _) in enumerate(updated, 1) if old_index}
                prefix = bytearray(part[:start])
                suffix = part[start + attr_count * attr_size:]
                struct.pack_into('<4H', prefix, node_header + 12, len(updated), positions.get(id_index, 0), positions.get(class_index, 0), positions.get(style_index, 0))
                part = bytes(prefix) + b''.join(a for _, a in updated) + suffix
                part = bytearray(part)
                struct.pack_into('<I', part, 4, len(part))
                part = bytes(part)
        result.append(part)
    if matched != 1:
        raise ValueError('Expected exactly one automotive back toolbar: ' + name)
    payload = b''.join(result)
    return struct.pack('<HHI', 3, header, header + len(payload)) + payload
