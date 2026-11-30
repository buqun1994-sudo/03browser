"""Generate launcher overrides from the approved 03 Browser artwork."""
import io
import struct
import subprocess
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path
from PIL import Image
from android_resources import chunks, StringPool

ROOT = Path(__file__).resolve().parents[1]
BACKGROUND = '#FAF8FE'
ADAPTIVE = frozenset({'res/drawable-v26/ic_launcher.xml', 'res/drawable-v26/ic_launcher_round.xml'})

def adaptive_background(data):
    parts = list(chunks(data, 8))
    pool = StringPool(next(part for kind, part in parts if kind == 1))
    result, matched = [], 0
    for kind, part in parts:
        if kind == 0x102 and pool.values[struct.unpack_from('<I', part, 20)[0]] == 'background':
            part = bytearray(part)
            start, size, count = struct.unpack_from('<3H', part, 24)
            assert size == 20 and count == 1
            offset = 16 + start
            assert part[offset + 15] == 1
            assert struct.unpack_from('<I', part, offset + 16)[0] in (0x0106000b, 0x7f110002)
            struct.pack_into('<I', part, offset + 16, 0x7f110002)
            part = bytes(part)
            matched += 1
        result.append(part)
    assert matched == 1
    return data[:8] + b''.join(result)

def vector(monochrome):
    ns = 'http://schemas.android.com/apk/res/android'
    ET.register_namespace('android', ns)
    attr = lambda key: '{' + ns + '}' + key
    root = ET.Element('vector', {attr('width'): '108dp', attr('height'): '108dp', attr('viewportWidth'): '1024', attr('viewportHeight'): '1024'})
    group = ET.SubElement(root, 'group', {attr('scaleX'): str(66 / 108), attr('scaleY'): str(66 / 108), attr('translateX'): str(1024 * 21 / 108), attr('translateY'): str(1024 * 21 / 108)})
    svg = ET.parse(ROOT / 'artwork/03browser-logo.svg').getroot()
    for source_group in svg.findall('{http://www.w3.org/2000/svg}g'):
        for path in source_group.findall('{http://www.w3.org/2000/svg}path'):
            values = {attr('fillColor'): '#FF000000' if monochrome else source_group.attrib['fill'], attr('pathData'): path.attrib['d']}
            if path.get('fill-rule') == 'evenodd': values[attr('fillType')] = 'evenOdd'
            ET.SubElement(group, 'path', values)
    return ET.tostring(root, encoding='utf-8', xml_declaration=True)

def icon_overrides(original, work, tools, android):
    image = Image.open(ROOT / 'artwork/03browser-logo.png').convert('RGBA')
    assert image.size == (1024, 1024)
    result = {}
    for entry in original.namelist():
        if entry in ADAPTIVE:
            result[entry] = adaptive_background(original.read(entry))
        elif entry.startswith('res/mipmap-') and entry.rsplit('/', 1)[-1] in ('app_icon', 'layered_app_icon', 'layered_app_icon_background'):
            size = Image.open(io.BytesIO(original.read(entry))).size
            if entry.endswith('/app_icon'):
                value = image.resize(size, Image.Resampling.LANCZOS)
            elif entry.endswith('/layered_app_icon_background'):
                value = Image.new('RGBA', size, BACKGROUND)
            else:
                value = Image.new('RGBA', size, (0, 0, 0, 0))
                side = round(size[0] * 66 / 108)
                value.alpha_composite(image.resize((side, side), Image.Resampling.LANCZOS), ((size[0] - side) // 2, (size[1] - side) // 2))
            output = io.BytesIO()
            value.save(output, format='PNG')
            result[entry] = output.getvalue()
    resource_dir = work / 'icon-res/drawable'
    resource_dir.mkdir(parents=True, exist_ok=True)
    for name, mono in [('themed_app_icon', True), ('layered_app_icon_foreground', False)]:
        (resource_dir / (name + '.xml')).write_bytes(vector(mono))
    manifest = work / 'icon-manifest.xml'
    manifest.write_text('<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.ninepointnine.browser.icons"><uses-sdk android:minSdkVersion="26"/></manifest>')
    compiled, linked = work / 'icon-compiled.zip', work / 'icon-linked.apk'
    subprocess.run([str(tools / 'aapt2'), 'compile', '--dir', str(resource_dir.parent), '-o', str(compiled)], check=True)
    subprocess.run([str(tools / 'aapt2'), 'link', '-I', str(android), '--manifest', str(manifest), '-o', str(linked), str(compiled)], check=True)
    with zipfile.ZipFile(linked) as z:
        result['res/drawable/themed_app_icon.xml'] = z.read('res/drawable/themed_app_icon.xml')
        result['res/mipmap-nodpi-v4/layered_app_icon_foreground.xml'] = z.read('res/drawable/layered_app_icon_foreground.xml')
    assert len(result) == 19 and all(name in original.namelist() for name in result)
    return result
