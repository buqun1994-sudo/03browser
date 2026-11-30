"""03 Music package names shared by the Android manifest and Java caller check."""

DEBUG_PACKAGE = 'com.ninepointnine.music.test'
RELEASE_PACKAGE = 'com.ninepointnine.music'


def write_music_caller_config(work):
    source = work / 'generated/com/ninepointnine/browser/MusicCallerConfig.java'
    source.parent.mkdir(parents=True, exist_ok=True)
    source.write_text(f'''package com.ninepointnine.browser;

final class MusicCallerConfig {{
    static final String DEBUG_PACKAGE = "{DEBUG_PACKAGE}";
    static final String RELEASE_PACKAGE = "{RELEASE_PACKAGE}";
}}
''', encoding='ascii')
    return source
