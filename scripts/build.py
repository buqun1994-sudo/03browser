#!/usr/bin/env python3
"""Build a pinned upstream APK with maintained 03 Browser Java and Smali patches."""
import argparse, hashlib, os, subprocess, zipfile
from pathlib import Path
from android_resources import (
    adapt_manifest, adapt_resources, adapt_layout, AUTOMOTIVE_TOOLBAR_LAYOUTS,
    VERSION_CODE, VERSION_NAME,
)
from browser_icons import icon_overrides
from music_caller_config import write_music_caller_config

DIGEST = '5983d705dccbf30836a86d4fe7da431e15c8b04c175c29a6c681f0031c698d3c'

def run(args, **kwargs):
    subprocess.run([str(a) for a in args], check=True, **kwargs)

def build(input_apk, decoded, source, work, java_home, sdk, apktool, signing_key, signing_cert):
    assert hashlib.sha256(input_apk.read_bytes()).hexdigest() == DIGEST, 'Unexpected upstream input'
    work.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ, JAVA_HOME=str(java_home))
    env['PATH'] = str(java_home / 'bin') + os.pathsep + env.get('PATH', '')
    tools = sdk / 'build-tools/36.0.0'
    android = sdk / 'platforms/android-36/android.jar'
    classes, dex = work / 'classes', work / 'dex'
    classes.mkdir(exist_ok=True); dex.mkdir(exist_ok=True)
    files = sorted(source.rglob('*.java'))
    assert files, 'No maintained Java input'
    files.append(write_music_caller_config(work))
    run([java_home / 'bin/javac', '--release', '8', '-classpath', android, '-d', classes, *files], env=env)
    class_files = sorted(classes.rglob('*.class'))
    jar = work / 'browser-adapter.jar'
    with zipfile.ZipFile(jar, 'w', zipfile.ZIP_DEFLATED) as z:
        for f in class_files: z.write(f, f.relative_to(classes).as_posix())
    run([tools / 'd8', '--min-api', '28', '--lib', android, '--output', dex, jar], env=env)
    patches = Path(__file__).resolve().parents[1] / 'smali'
    import shutil
    for patch in sorted(patches.rglob('*.smali')):
        destination = decoded / 'smali' / patch.relative_to(patches)
        destination.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(patch, destination)
    run([java_home / 'bin/java', '-jar', apktool, 'b', decoded, '-o', work / 'smali-check.apk'], env=env)
    main_dex = decoded / 'build/apk/classes.dex'
    assert main_dex.is_file()
    unsigned = work / 'unsigned.apk'
    with zipfile.ZipFile(input_apk) as original:
        icons = icon_overrides(original, work, tools, android)
    with zipfile.ZipFile(input_apk) as original, zipfile.ZipFile(unsigned, 'w') as out:
        for entry in original.infolist():
            name = entry.filename
            if name.startswith('META-INF/') and name.upper().endswith(('.SF', '.RSA', '.DSA', '.EC', 'MANIFEST.MF')): continue
            if name == 'classes.dex': value = main_dex.read_bytes()
            elif name == 'AndroidManifest.xml': value = adapt_manifest(original.read(name))
            elif name == 'resources.arsc': value = adapt_resources(original.read(name))
            elif name in icons: value = icons[name]
            elif name in AUTOMOTIVE_TOOLBAR_LAYOUTS: value = adapt_layout(name, original.read(name))
            else: value = original.read(name)
            if name.startswith('lib/') and name.endswith('.so'): entry.compress_type = zipfile.ZIP_DEFLATED
            out.writestr(entry, value)
        out.writestr('classes2.dex', (dex / 'classes.dex').read_bytes(), compress_type=zipfile.ZIP_DEFLATED)
    aligned, signed = work / 'aligned.apk', work / '03-browser.apk'
    run([tools / 'zipalign', '-p', '-f', '4', unsigned, aligned], env=env)
    run([tools / 'apksigner', 'sign', '--key', signing_key, '--cert', signing_cert, '--out', signed, aligned], env=env)
    run([tools / 'apksigner', 'verify', '--verbose', '--print-certs', signed], env=env)
    run([tools / 'zipalign', '-c', '-p', '4', signed], env=env)
    check = subprocess.run([str(tools / 'aapt2'), 'dump', 'badging', str(signed)], capture_output=True, text=True, check=True)
    assert "name='com.ninepointnine.browser'" in check.stdout and "application-label:'03浏览器'" in check.stdout
    assert f"versionCode='{VERSION_CODE}' versionName='{VERSION_NAME}'" in check.stdout, 'Unexpected browser version'
    with zipfile.ZipFile(input_apk) as original, zipfile.ZipFile(signed) as candidate:
        libs = [i for i in candidate.infolist() if i.filename.startswith('lib/') and i.filename.endswith('.so')]
        assert all(i.compress_type == zipfile.ZIP_DEFLATED for i in libs)
        assert all(candidate.read(i.filename) == original.read(i.filename) for i in libs)
        for i in original.infolist():
            if i.filename.startswith(('res/', 'assets/')):
                expected = icons[i.filename] if i.filename in icons else adapt_layout(i.filename, original.read(i.filename)) if i.filename in AUTOMOTIVE_TOOLBAR_LAYOUTS else original.read(i.filename)
                assert candidate.read(i.filename) == expected, i.filename
    print('Output:', signed)
    print('SHA256:', hashlib.sha256(signed.read_bytes()).hexdigest())

if __name__ == '__main__':
    p = argparse.ArgumentParser()
    for argument in ['input-apk', 'decoded', 'source', 'work', 'java-home', 'sdk', 'apktool', 'signing-key', 'signing-cert']:
        p.add_argument('--' + argument, type=Path, required=True)
    a = p.parse_args()
    build(a.input_apk, a.decoded, a.source, a.work, a.java_home, a.sdk, a.apktool, a.signing_key, a.signing_cert)
