#!/usr/bin/env python3
"""Build the standalone fixture instrumentation APK; never access a device."""
import argparse
import hashlib
import os
from pathlib import Path
import subprocess
import tempfile
import zipfile


ROOT = Path(__file__).resolve().parents[1]


def run(command, env):
    subprocess.run([str(argument) for argument in command], env=env, check=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--java-home', type=Path, default=Path('/Users/q/Documents/Projects/dev/desktop-lyrics-toolchain/jdk17/Contents/Home'))
    parser.add_argument('--sdk', type=Path, default=Path.home() / 'Library/Android/sdk')
    parser.add_argument('--keystore', type=Path, default=ROOT.parent / '03地图/.tmp/gecko-login-probe/probe-debug.keystore')
    parser.add_argument('--alias', default='androiddebugkey')
    parser.add_argument('--out', type=Path, default=ROOT / '.work/ui-check/browser-ui-check.apk')
    args = parser.parse_args()
    env = dict(os.environ, JAVA_HOME=str(args.java_home))
    env['PATH'] = str(args.java_home / 'bin') + os.pathsep + env.get('PATH', '')
    env.setdefault('UICHECK_STORE_PASSWORD', 'android')
    env.setdefault('UICHECK_KEY_PASSWORD', 'android')
    tools = args.sdk / 'build-tools/36.0.0'
    android = args.sdk / 'platforms/android-36/android.jar'
    source = ROOT / 'tests/ui/Runner.java'
    manifest = ROOT / 'tests/ui/AndroidManifest.xml'
    for path in [args.java_home / 'bin/javac', android, source, manifest, args.keystore,
                 tools / 'd8', tools / 'aapt2', tools / 'apksigner', tools / 'zipalign']:
        if not path.is_file():
            parser.error('Missing input: ' + str(path))
    args.out = args.out.resolve()
    args.out.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='build-', dir=args.out.parent) as temporary:
        work = Path(temporary)
        classes = work / 'classes'
        dex = work / 'dex'
        classes.mkdir()
        dex.mkdir()
        run([args.java_home / 'bin/javac', '--release', '8', '-encoding', 'UTF-8',
             '-classpath', android, '-d', classes, source], env)
        jar = work / 'ui-check.jar'
        with zipfile.ZipFile(jar, 'w', zipfile.ZIP_DEFLATED) as archive:
            for path in sorted(classes.rglob('*.class')):
                archive.write(path, path.relative_to(classes).as_posix())
        run([tools / 'd8', '--min-api', '28', '--lib', android, '--output', dex, jar], env)
        unsigned = work / 'unsigned.apk'
        run([tools / 'aapt2', 'link', '-I', android, '--manifest', manifest,
             '--min-sdk-version', '28', '--target-sdk-version', '36', '-o', unsigned], env)
        with zipfile.ZipFile(unsigned, 'a', zipfile.ZIP_DEFLATED) as archive:
            archive.write(dex / 'classes.dex', 'classes.dex')
        aligned = work / 'aligned.apk'
        run([tools / 'zipalign', '-p', '-f', '4', unsigned, aligned], env)
        run([tools / 'apksigner', 'sign', '--ks', args.keystore, '--ks-key-alias', args.alias,
             '--ks-pass', 'env:UICHECK_STORE_PASSWORD', '--key-pass', 'env:UICHECK_KEY_PASSWORD',
             '--out', args.out, aligned], env)
    run([tools / 'apksigner', 'verify', '--verbose', '--print-certs', args.out], env)
    run([tools / 'zipalign', '-c', '-p', '4', args.out], env)
    run([tools / 'aapt2', 'dump', 'badging', args.out], env)
    print('APK:', args.out)
    print('SHA256:', hashlib.sha256(args.out.read_bytes()).hexdigest())
    print('am instrument -w -e text 全屏 -e action click com.ninepointnine.browser.uicheck/.Runner')


if __name__ == '__main__':
    main()
