#!/usr/bin/env python3
"""Offline credential/session regression using synthetic Android/native stand-ins only."""
import argparse
import subprocess
from pathlib import Path

from music_caller_config import write_music_caller_config


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--java-home', type=Path, required=True)
    parser.add_argument('--work', type=Path, default=Path('.work/offline-tests'))
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    work = args.work if args.work.is_absolute() else root / args.work
    classes = work / 'classes'
    classes.mkdir(parents=True, exist_ok=True)
    source = root / 'src/com/ninepointnine/browser'
    files = sorted((root / 'tests/stubs').rglob('*.java'))
    files += [source / name for name in ('CredentialCookiePolicy.java', 'CredentialCookieBridge.java', 'CredentialLoginSessionState.java', 'CredentialLoginBarState.java', 'VerificationCookieHeader.java')]
    test_sources = root / 'tests/java/com/ninepointnine/browser'
    files += sorted(test_sources.glob('*.java'))
    files += [source / 'MusicCredentialCaller.java', write_music_caller_config(work)]
    subprocess.run([str(args.java_home / 'bin/javac'), '--release', '8', '-d', str(classes), *map(str, files)], check=True)
    for name in ('CredentialCookiePolicyTest', 'CredentialCookieBridgeTest', 'CredentialLoginSessionStateTest', 'CredentialLoginBarStateTest', 'VerificationCookieHeaderTest', 'MusicCredentialCallerTest'):
        subprocess.run([str(args.java_home / 'bin/java'), '-cp', str(classes), 'com.ninepointnine.browser.' + name], check=True)


if __name__ == '__main__':
    main()
