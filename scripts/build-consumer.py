#!/usr/bin/env python3
"""Build an independently signed third-party credential consumer fixture."""
import argparse, os, subprocess, tempfile, zipfile
from pathlib import Path
from music_caller_config import DEBUG_PACKAGE, RELEASE_PACKAGE
ROOT = Path(__file__).resolve().parents[1]

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--java-home',type=Path,default=Path('/Users/q/Documents/Projects/dev/desktop-lyrics-toolchain/jdk17/Contents/Home'))
    p.add_argument('--sdk',type=Path,default=Path.home()/'Library/Android/sdk')
    p.add_argument('--keystore',type=Path,default=ROOT.parent/'03地图/.tmp/gecko-login-probe/probe-debug.keystore')
    p.add_argument('--out',type=Path,default=ROOT/'.work/consumer/consumer-independent.apk')
    emulator=p.add_mutually_exclusive_group()
    emulator.add_argument('--emulator-music-package', choices=(DEBUG_PACKAGE, RELEASE_PACKAGE), help='synthetic v2 caller; isolated emulators only')
    emulator.add_argument('--emulator-adapter-from',type=Path,help='use the adapter DEX from a built browser APK; isolated emulators only')
    a=p.parse_args()
    if (a.emulator_music_package or a.emulator_adapter_from) and a.out.resolve() == p.get_default('out'):
        p.error('Specify a separate --out for the emulator-only fixture')
    a.out.parent.mkdir(parents=True,exist_ok=True)
    env=dict(os.environ,JAVA_HOME=str(a.java_home));env['PATH']=str(a.java_home/'bin')+os.pathsep+env.get('PATH','')
    env.setdefault('CONSUMER_STORE_PASSWORD','android');env.setdefault('CONSUMER_KEY_PASSWORD','android')
    tools=a.sdk/'build-tools/36.0.0';android=a.sdk/'platforms/android-36/android.jar'
    def run(command):subprocess.run([str(v) for v in command],env=env,check=True)
    with tempfile.TemporaryDirectory(prefix='consumer-build-',dir=a.out.parent) as tmp:
        work=Path(tmp);classes=work/'classes';dex=work/'dex';classes.mkdir();dex.mkdir()
        manifest=ROOT/'tests/consumer/AndroidManifest.xml'
        if a.emulator_adapter_from:
            manifest=ROOT/'tests/consumer/VerificationAdapterManifest.xml'
            with zipfile.ZipFile(a.emulator_adapter_from) as source:
                adapter=source.read('classes2.dex')
        else:
            run([a.java_home/'bin/javac','--release','8','-encoding','UTF-8','-classpath',android,'-d',classes,*sorted((ROOT/'tests/consumer').rglob('*.java'))])
            jar=work/'consumer.jar'
            with zipfile.ZipFile(jar,'w',zipfile.ZIP_DEFLATED) as z:
                for f in classes.rglob('*.class'):z.write(f,f.relative_to(classes).as_posix())
            run([tools/'d8','--min-api','28','--lib',android,'--output',dex,jar])
            adapter=(dex/'classes.dex').read_bytes()
        unsigned=work/'unsigned.apk'
        rename=['--rename-manifest-package',a.emulator_music_package] if a.emulator_music_package else []
        run([tools/'aapt2','link','-I',android,'--manifest',manifest,'-o',unsigned,*rename])
        with zipfile.ZipFile(unsigned,'a',zipfile.ZIP_DEFLATED) as z:z.writestr('classes.dex',adapter)
        aligned=work/'aligned.apk';run([tools/'zipalign','-p','4',unsigned,aligned])
        run([tools/'apksigner','sign','--ks',a.keystore,'--ks-key-alias','androiddebugkey','--ks-pass','env:CONSUMER_STORE_PASSWORD','--key-pass','env:CONSUMER_KEY_PASSWORD','--out',a.out,aligned])
    run([tools/'apksigner','verify',a.out]);print('Consumer:',a.out)
if __name__=='__main__':main()
