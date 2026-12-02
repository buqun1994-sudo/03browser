#!/usr/bin/env python3
"""Run synthetic credential handoff checks on an explicitly selected Android device.

Only the independent fixture's metadata is retained. No real account values are
read, displayed, or saved. Browser and fixtures must be installed beforehand.
"""
import argparse
from pathlib import Path
import re
import shlex
import subprocess
import time
import urllib.parse
from xml.etree import ElementTree

from music_caller_config import DEBUG_PACKAGE, RELEASE_PACKAGE

ROOT = Path(__file__).resolve().parents[1]

def verification_regression(adb, expect_lost_result, diagnostics):
    """Kill only the background launcher process; the verification window must survive."""
    browser = 'com.ninepointnine.browser'
    verifier = browser + ':site_verification'
    other = 'com.ninepointnine.credentialfixture'
    entry = other + '.CredentialConsumerActivity'
    ui_xml = '/data/local/tmp/03browser-verification-fixture.xml'

    def shell(*args, check=True):
        return subprocess.run(adb+['shell', *args], text=True, capture_output=True, check=check, timeout=15).stdout.strip()

    if not adb[-1].startswith('emulator-') or shell('getprop', 'ro.kernel.qemu') != '1' or not shell('run-as', browser, 'id'):
        raise RuntimeError('This regression requires an isolated emulator with the debuggable adapter fixture')

    def nodes():
        if 'dumped to' not in shell('uiautomator', 'dump', ui_xml, check=False):
            return ()
        return ElementTree.fromstring(shell('cat', ui_xml)).iter('node')

    def find_node(test, label):
        deadline = time.monotonic() + 25
        while time.monotonic() < deadline:
            for node in nodes():
                if test(node):
                    return node
        raise AssertionError('Did not find expected fixture state: ' + label)

    def text_node(text):
        return find_node(lambda n: n.get('text') == text and n.get('enabled') == 'true', text)

    def tap(node):
        left, top, right, bottom = map(int, re.findall(r'\d+', node.get('bounds')))
        shell('input', 'tap', str((left+right)//2), str((top+bottom)//2))

    def launch(caller, observe=False):
        component = caller + '/' + entry
        resolved = shell('cmd', 'package', 'resolve-activity', '--brief', '-n', component).splitlines()
        if not resolved or resolved[-1] not in (component, other + '/.CredentialConsumerActivity'):
            raise RuntimeError('Missing synthetic caller: ' + caller)
        shell('am', 'force-stop', caller)
        shell('am', 'start', '-W', '-n', component, '--ez', 'verification_fixture', 'true',
              '--ez', 'verification_diagnostics', str(observe).lower())

    def run_case(caller, cancel=False, kill_main=True):
        launch(caller, diagnostics)
        finish = '完成登录并返回FIXTURE'
        text_node(finish)
        if kill_main:
            main_pid = shell('pidof', browser)
            verification_pid = shell('pidof', verifier)
            assert main_pid.isdecimal() and verification_pid.isdecimal() and main_pid != verification_pid
            shell('am', 'kill', browser)
            deadline = time.monotonic() + 5
            while shell('pidof', browser, check=False) and time.monotonic() < deadline:
                time.sleep(.1)
            assert not shell('pidof', browser, check=False) and shell('pidof', verifier) == verification_pid
        elif not cancel:
            tap(text_node(finish))
            text_node('请先完成网页中的验证，再返回 MyGo Music')
        if cancel:
            tap(text_node('取消登录'))
        else:
            tap(find_node(lambda n: n.get('package') == browser and n.get('class') == 'android.webkit.WebView', 'synthetic WebView'))
            tap(text_node(finish))
        status = ('pending replies=0 returns=0' if expect_lost_result and kill_main else
                  'canceled replies=1 returns=1' if cancel else 'success replies=1 returns=1')
        if diagnostics:
            status += ' diagnostics=confirmed'
        text_node('verification=' + status)
        print(f'PASS {caller} main_killed={kill_main}: {status}', flush=True)

    # Confirm the fixture itself can complete against the old APK before testing its process-death regression.
    run_case(RELEASE_PACKAGE, kill_main=False)
    run_case(RELEASE_PACKAGE)
    if not expect_lost_result:
        run_case(DEBUG_PACKAGE)
        run_case(RELEASE_PACKAGE, cancel=True)
        launch(other)
        text_node('verification=rejected replies=1 returns=1')
        print('PASS unlisted caller rejected without a credential payload', flush=True)
    shell('rm', '-f', ui_xml)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--adb', default=str(Path.home()/'Library/Android/sdk/platform-tools/adb'))
    parser.add_argument('--serial', required=True)
    parser.add_argument('--seed', action='store_true')
    parser.add_argument('--verification', action='store_true', help='run the two-process WebView regression on an isolated emulator')
    parser.add_argument('--expect-lost-result', action='store_true', help='demonstrate the old failure after the browser launcher process dies')
    parser.add_argument('--verification-diagnostics', action='store_true', help='also validate the opt-in v2 diagnostics across processes')
    args = parser.parse_args()
    adb = [args.adb, '-s', args.serial]
    if args.verification:
        if args.seed:
            parser.error('--verification does not use ordinary browser cookies')
        if args.verification_diagnostics and args.expect_lost_result:
            parser.error('diagnostics requires the current browser fixture')
        verification_regression(adb, args.expect_lost_result, args.verification_diagnostics)
        return
    if args.expect_lost_result or args.verification_diagnostics:
        parser.error('--expect-lost-result and --verification-diagnostics require --verification')
    report = []
    def instrument(launch, action, text=None, url=None):
        command=['am','instrument','-w','-e','launch',launch,'-e','action',action]
        if text is not None: command += ['-e','text',text]
        if url is not None: command += ['-e','url',url]
        command += ['com.ninepointnine.browser.uicheck/.Runner']
        reply = subprocess.run(adb+['shell',shlex.join(command)],text=True,capture_output=True,check=True,timeout=45)
        if reply.stderr.strip(): raise RuntimeError('Instrumentation returned an unexpected stderr')
        return reply.stdout
    if args.seed:
        for name,path,http_only in [('test_session','/',False),('test_http_only','/',True),('test_restricted','/restricted',True),('test_domain','/',True)]:
            header=name+'=03-browser-fixture; Path='+path+'; Secure; Max-Age=3600'+('; HttpOnly' if http_only else '')
            if name == 'test_domain': header += '; Domain=httpbin.org'
            url='https://httpbin.org/response-headers?'+urllib.parse.urlencode({'Set-Cookie':header})
            reply=instrument('seed','seed-proof',text=name,url=url)
            if 'synthetic_seed_ready=true' not in reply: raise RuntimeError('Synthetic seed page not ready: '+reply)
        proof=instrument('seed','synthetic-proof',url='https://httpbin.org/cookies')
        if 'cookie_echo=true test_session=true test_http_only=true' not in proof:
            raise RuntimeError('Synthetic seed presence was not confirmed')
        print('Synthetic ordinary + HttpOnly cookie presence confirmed',flush=True)
    cases=[
        ('complete','请求指定 Cookie|仅交付这一次|result',['RESULT_OK','数量：2','状态：complete','test_session；合成值匹配=true；HttpOnly=false','test_http_only；合成值匹配=true；HttpOnly=true']),
        ('partial','测试部分命中|仅交付这一次|result',['RESULT_OK','数量：2','状态：partial','test_missing_03browser']),
        ('other_site','测试跨站点无结果|仅交付这一次|result',['RESULT_OK','数量：0','状态：no_matching_cookies']),
        ('wrong_path','测试路径不匹配|仅交付这一次|result',['RESULT_OK','数量：0','状态：no_matching_cookies']),
        ('matching_path','测试指定路径可接收|仅交付这一次|result',['RESULT_OK','数量：1','状态：complete','test_restricted；合成值匹配=true；HttpOnly=true']),
        ('missing_name','测试不存在名称|仅交付这一次|result',['RESULT_OK','数量：0','状态：no_matching_cookies']),
        ('empty_names','测试空名称拒绝|result',['RESULT_CANCELED；错误=invalid_request']),
        ('http_rejected','测试 HTTP 拒绝|result',['RESULT_CANCELED；错误=invalid_request']),
        ('user_cancel','请求指定 Cookie|取消|result',['RESULT_CANCELED；错误=user_canceled']),
    ]
    for name,sequence,expected in cases:
        first=sequence.split('|',1)[0]
        reply=instrument('fixture','sequence','scroll:fixture:'+first+'|'+sequence)
        for match in expected:
            if match not in reply: raise AssertionError(name+' failed: missing '+match+'; metadata='+reply)
        print('PASS '+name+'\n'+reply.strip(),flush=True)
        report.append('PASS '+name+'\n'+reply.strip())
    subprocess.run(adb+['shell','am','force-stop','com.ninepointnine.browser'],check=True,timeout=10)
    reply=instrument('fixture','sequence','请求指定 Cookie|仅交付这一次|result')
    for match in cases[0][2]:
        if match not in reply: raise AssertionError('cold_standalone_activity failed: '+reply)
    report.append('PASS cold_standalone_activity\n'+reply.strip())
    print(report[-1],flush=True)
    evidence=ROOT/'.work/credential-e2e-metadata.txt'
    evidence.write_text('\n\n'.join(report)+'\n',encoding='utf-8')
    print('PASS all '+str(len(report))+' live cases; metadata: '+str(evidence))

if __name__=='__main__':main()
