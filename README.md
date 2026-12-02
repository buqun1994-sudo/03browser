# 03浏览器试用改造

- 应用身份：`com.ninepointnine.browser`，名称“03浏览器”；以官方 Cromite `138.0.7204.184` 的 arm32 APK 为固定输入，输入 SHA-256 由构建脚本校验。
- `src/` 是凭据交接和窗口切换 Java 源码，`smali/` 是与该版本绑定的六个修改入口；其余浏览器、资源和原生内核来自已核验的官方输入。不是新建 WebView 壳。
- `scripts/build.py` 接收输入 APK、生成的解包副本、源码、构建目录、工具链和仓库外签名路径；从本目录源码覆盖生成副本，执行 Java/D8/APKTool、资源身份修正、对齐、签名及资源/内核一致性检查。生成物全部放 `.work/`。
- 界面 owner：`scripts/android_resources.py` 将汽车布局中的专属返回栏从首帧设为 GONE/零尺寸，`Hm`/`Fm` 保持视频和配置变化后也不恢复它；`Q10.c` 把原缩放因子乘 `1.25`；`Ed`/`ChromeTabbedActivity.U` 负责主菜单，`WindowMode` 用车机普通应用 `ActivityOptions` freeform mode5 + launchBounds 调整同任务边界，并同步沉浸式状态、任务描述通知，让原厂顶栏和 Dock 随模式显隐。
- 凭据 owner：`CredentialRequestActivity` 负责第三方请求/用户确认/Activity Result；`CredentialCookieBridge` 接浏览器普通 Profile 的原生回调，包括 HttpOnly Cookie；`CredentialCookiePolicy` 只筛选请求站点、路径和指定名称。Cromite 默认分区 Cookie 按 Chromium 原生 PSL 计算的同站点分区精确匹配，拒绝其他顶层站点分区。测试在 `tests/`。

## 当前紫金 Logo

桌面 Logo 使用批准的紫色「03」＋金色连接点＋深色 BROWSER、浅紫白底，母版保存于 [SVG](artwork/03browser-logo.svg) 和 [PNG](artwork/03browser-logo.png)。[browser_icons.py](scripts/browser_icons.py) 在正式构建时生成五种密度的普通／自适应前景／背景及单色主题矢量，保留原资源 ID；自适应图标将完整画面置于 108dp 图层中央 66dp 安全区，避免圆形裁切丢失英文。构建 Python 需要 Pillow，Android 矢量通过现有 aapt2 编译。

本轮 [签名 APK](.work/logo-build/03-browser.apk) SHA-256=`74ba3e0ab4b93a558c6a8bee8ac06a2503867912faef200a36dd51ce634ad78e`，v2／v3、对齐、包身份、原生库 Deflate 和资源一致性核验通过。相较上一版仅 18 项图标资源字节变化（圆形 adaptive XML 已引用目标背景，保持原字节）；两个 DEX、Manifest、资源表及浏览器内核不变。已查看 [三种裁切预览](.work/logo-build/icon-preview.png)，包内四个相关二进制 XML 可解析、两个矢量均含母版的九条路径。[核验回执](.work/logo-build/logo-verification.json) 保存本轮包身份及差分。车机发现未命中，ADB 仅有模拟器，本轮未安装车机，桌面实际显示尚未实测。

## 138.0.7204.184-03.6：登录诊断回调

- 凭据协议仍为 v2。03 音乐开启诊断记录后，可在原请求附带可选 `diagnostics_callback`（Android `ResultReceiver`）。浏览器回传固定 `code` 和可选数值 `status`，不传地址、账号、Cookie、令牌、网页内容或异常原文。同一请求的接收器也交给独立验证进程；旧调用方和旧浏览器可继续按原协议登录。
- 区分请求校验、临时标签／独立验证页、页内扫码及二次验证、Cookie 读取、回执和回跳。`browser_result_dispatched`／`browser_return_dispatched` 表示浏览器发出回调，不表示音乐已收到。已开启诊断时验证页关闭前补读一次，最多等待 200 ms；诊断读不到不阻止原回执。只有音乐端沿用手动上传，浏览器不自行上报。
- 在下述隔离模拟器回归命令追加 `--verification-diagnostics`，验证 403／503 区分、完成时最后一条页内诊断、浏览器主进程被回收后的回传和取消；无内核夹具不用于车机或真实账号验收。
- 正式构建：`versionName=138.0.7204.184-03.6`、`versionCode=720418406`；签名 APK 为 `.work/release-03.6/03-browser.apk`，SHA-256=`20d6033dcc7361fb59dbe93f1e23f9aba88ec622e518b147f5c1acdda2392394`。v2／v3 签名、原签名身份、包名／版本、资源与原生库一致性检查通过。
- 离线六组回归与隔离模拟器诊断流程通过：403／503 状态码区分、最后一条页内事件、主进程退出后的完成回传、取消回传、正式／测试包名和未授权调用方拒绝。未能在模拟器安装完整浏览器包（没有匹配的原生 ABI）；未进行车机安装或真实账号验收。

## 138.0.7204.184-03.5：汽水二次验证直接回传

- 本地版本号 `720418405`。车机日志显示，验证窗口仍在前台时，系统可回收只负责启动它的浏览器主进程。旧窗口通过该进程转发结果，退出后虽能自然回到音乐，却没有完成登录回传。
- 验证窗口在 `:site_verification` 进程内用同一套结果格式和一次性回调直接交付。浏览器主进程只协调窗口占用和关闭，不再接收验证凭据，也不需要常驻；未确认、Cookie 范围、站点验证和调用方包名规则不变。无脚本的 Chromium 临时标签、v1 和 Activity Result 不走此分支。
- 回归入口：在独立模拟器中安装 `scripts/build-consumer.py --emulator-adapter-from <浏览器 APK>` 生成的无内核测试包，以及 `--emulator-music-package` 的正式／测试夹具和普通第三方夹具；所有输出分别指定 `--out`。运行 `python3 scripts/test-credential-device.py --serial <模拟器> --verification`。测试回收主进程后验证同一窗口仍在，完成和取消各回传一次；旧版可加 `--expect-lost-result` 对照。仅使用 `example.com` 上的合成 Cookie，测试包不可装车。

## 138.0.7204.184-03.4：03音乐登录按包名准入

- 本地版本号 `720418404`。浏览器从 Android 提供的两个回调读取创建者包名，确认两者一致。v2 接受 `com.ninepointnine.music.test` 和 `com.ninepointnine.music` 两个精确包名，移除了音乐 APK 签名检查和证书构建参数。Manifest 的 `<queries>` 与准入规则复用同一组包名。
- 音乐应用沿用现有请求和回传协议。v1 和旧 Activity Result 流程沿用既有规则。

## 138.0.7204.184-03.2：汽水二次验证

- 本地版本号 `720418402`。调用方传入的已验证站点文档由独立 `:site_verification` 进程承载。窗口先加载真实 HTTPS 入口，再展示本次网页验证，完成按钮只回传本次请求指定的会话字段。
- Apple Music 等网址登录继续使用 Chromium 临时标签；旧凭据接口继续沿用原流程。
- 已在 Android 模拟器验证 HTTPS 页面可见、未确认时提示继续、确认后回传合成结果、汽水公开站点正常渲染及取消返回。真实汽水账号验证由用户操作。

## 138.0.7204.184-03.1：独立浏览器登录

- 本地版本号 `720418401`，沿用上一版包名、签名和 Cromite 内核。旧 Activity Result 和 v1 无中间页调用保持原流程。
- `protocol_version=2` 由匹配包名和签名的 MyGo Music 发起。登录页和结果站点可以是不同的 HTTPS 主机；结果来自本次 Chromium 临时标签，限结果站点、路径和分区，不回退到普通 Profile。用户点击完成后走一次性回调；取消或超时不交付凭据。
- 可选 `bootstrap_html` 由可信宿主内置并传入，只用于本次临时会话。音乐服务的验证和账号校验逻辑留在 MyGo，不进入浏览器。

## 当前无可见中间页登录

新的显式组件为 `com.ninepointnine.browser/com.ninepointnine.browser.CredentialLoginLaunchActivity`，action 仍为 `com.ninepointnine.browser.action.REQUEST_SITE_CREDENTIAL`。调用方使用普通 `startActivity`，传入 HTTPS `site_url`、`cookie_names`（String[] 或 ArrayList）、唯一 `request_id`、`login_flow=true`、同源 HTTPS `login_url`、`required_cookie_names` 和可选显示提示 `caller_display_name`，另外传入两个 PendingIntent：

- `result_callback`：调用应用创建的一次性可变广播 PendingIntent，指向其私有显式 Receiver，用于接收本次最小结果。
- `return_callback`：同一应用创建的一次性不可变 Activity PendingIntent，指向其主页面，用于完成或取消后直接返回。

浏览器核对两个 PendingIntent 的 `creatorPackage` 相同，并通过 PackageManager 取得真实应用标签；v2 同时执行上文的精确包名校验。新入口的 Manifest 主题是系统 `Theme.NoDisplay`，`onCreate` 验证后注册只持有 applicationContext 的 `CredentialLoginSession` 并立即 `finish()`；Session 将普通 Chrome 的 ACTION_VIEW、NEW_TASK|SINGLE_TOP 启动放到主线程队列，在 NoDisplay 结束后使用 applicationContext 发起，已失效或被替换的 Session 不执行排队启动。每次请求加 `Browser.EXTRA_CREATE_NEW_TAB=true` 与当前浏览器 `EXTRA_APPLICATION_ID`，打开 login_url 的新普通标签；该参数由已固定 Cromite 的 `Qx0.l(Intent)` 实际解析路径核对，不复用旧登录标签或进入无痕模式。没有 setContentView、透明等待页面或持续存活的中间 Activity。

`CredentialLoginFlow` 为新内存 Session 和旧 Activity Result 请求共用同一组浏览器底栏。用户明确点击完成且浏览器拥有焦点、owner 有效、按钮可见时读取普通 Profile 原生 Cookie；Cookie 回调再次核对相同条件。缺必需名称时直接留在 Chrome 重试、不发送结果。成功调用 `result_callback.send(context, Activity.RESULT_OK, resultIntent)`，resultIntent 含 `credentials_json`、`request_id`、`result_code=-1`、`protocol_version`、`site_url`、`status`；JSON 保持原 cookie 结构，仅返回请求名称。随后调用 `return_callback.send()` 直接返回来源应用。取消发送 RESULT_CANCELED、`result_code=0`、`error_code=user_canceled` 与本次 request_id 后返回，不读取 Cookie。BroadcastReceiver 可读取 Android resultCode，也可使用兼容字段 result_code。

Session 只使用进程内存；有脚本的验证结果由验证窗口交付，其余由浏览器主进程交付。背景等待不取消、不自动交付；完成、取消、超时或回调失效均结束 Session、移除按钮并恢复网页边距。回调已取消时显示可读 Toast，不记录或持久化 payload。相同 creatorPackage 的新请求可以静默替换旧 Session：取消在途读取并清理底栏，不发送旧回调、不跳回旧来源页面；不同调用方及旧 Activity Result 模式保持忙碌处理。这样来源应用自行取消或进程重建后能够重新发起登录。Flow 分离弱 Chrome 实例与当前按钮／页面引用：新 owner 注册时即恢复已存活浏览器底栏；Chrome `onNewIntent` 在原处理后执行有限 post-layout 恢复，温启动无需等待 onResume。底栏复用必须确认两个按钮仍附着于当前内容根且预留边距的 page 仍是当前 page；decor 的弱 Activity 布局监听在关闭标签、移除按钮或替换内容后重新附加同一个底栏并恢复旧 page 边距，Session 结束移除监听和按钮，不需要 force-stop 或清 Cookie。登录按钮继续不启用 `filterTouchesWhenObscured`，避免已验证的车机浮层触摸兼容问题。

当前无页包从维护源码完成 Java/D8/APKTool、资源／内核一致性、对齐和签名验证；SHA-256=`f61ebc66d31cd2a59a97ffa26b2644b977c37d7d5e4c4e76568fb9bd4f0358f5`，大小 `138776051` 字节，两份原生库全部 Deflate。实际 Manifest 已核对新组件 exported=true 与 Theme.NoDisplay。离线回归107项通过（策略55、原生回调17、Session状态26、温启动／内容替换底栏规则9）；重跑入口 `python3 scripts/test-offline.py --java-home <JDK17路径>`。本轮已与地图43b08修正包保留数据覆盖安装并核对两包设备哈希：温浏览器登录标签5→6，再次登录6→7，同PID27174；关闭本次测试标签7→6后底栏保留，正常重开浏览器仍有两按钮；地图取消后再次登录6→7、两按钮恢复，未force-stop或清Cookie。完成和取消均直接回原歌词设置，任务历史无中间Activity；当前Apple会话在官方验证时被拒绝，地图原位显示重试，不将此前真实成功或合成用例算作本次真实账号成功。仅固定状态证据见[地图最终实车元数据](../03地图/apk-work/apple-no-pages-final-e2e-metadata.json)。以下为此前包历史结果。

## 兼容的旧Activity Result接口及历史验证

第三方应用使用 `startActivityForResult` 发起显式组件 `com.ninepointnine.browser/com.ninepointnine.browser.CredentialRequestActivity`，action 为 `com.ninepointnine.browser.action.REQUEST_SITE_CREDENTIAL`；extras 为 HTTPS `site_url`、非空 `cookie_names`（字符串数组或 ArrayList）和 `request_id`。用户点击“仅交付这一次”后，`RESULT_OK` 返回 `credentials_json`：`protocol_version`、`site_url`、`request_id`、`status`、`cookies`、`missing_names`。每个 cookie 包含 `name/value/domain/path/secure/http_only`。无需密钥、签名门禁或配对；没有调用者、取消及无效请求返回 `RESULT_CANCELED`。

可选登录模式：在原请求上增加 `login_flow=true`、同源 HTTPS `login_url`（未传则用 `site_url`）、`required_cookie_names`（String[] 或 ArrayList，非空且必须是 `cookie_names` 的子集；未传则默认所有请求名称必需）。浏览器自动在完整普通标签中打开登录页，沿用已有登录态，不清 Cookie、不重启或关闭用户标签。只有本次内存会话存在时显示“完成登录并返回”按钮，底部预留按钮带避免盖住网页；点击后仅当原会话 owner 有效、浏览器窗口拥有焦点且完成按钮可见时，在完整浏览器仍处于前台的情况下读取 Cookie；回调再次核验同样条件。合格结果只短暂保存在内存中，再从原请求 Activity 上下文用 REORDER_TO_FRONT|SINGLE_TOP 返回同实例，onResume 同步发送 Activity Result 并结束请求，不在请求页前台等待异步原生读取。恢复焦点、返回页面、进程重建不自动交付。未读取到所有必需名称时不返回空成功，保留请求并提示“尚未检测到登录，请完成登录后重试”，直接留在原浏览器任务/标签，不往返切任务或重新打开登录 URL；其它可选名称可缺失并返回 partial。结束、取消或请求 Activity 销毁移除按钮和预留边距，不使用 SYSTEM_ALERT_WINDOW。按钮只作命令，不采用调用方提供的显示名作为来源身份；确认页保留 PackageManager 解析的真实应用名与包名。

前轮合成登录流验收包（SHA-256=`a1c8eda0c7a47d9c9dd8a0b8d99b6b8c2b51cf0b6e53f225047d47241e4c18c2`）的登录模式实车验收通过：第三方请求页打开完整浏览器，完成按钮返回两条合成 Cookie，实际值与 HttpOnly 属性匹配，`RESULT_OK` 定向返回原调用应用，站点、request_id 和 complete 状态正确；缺少必需 Cookie 时连续点击两次，Chrome 与完成按钮均保持可见且未发送结果；“取消登录”返回 `RESULT_CANCELED/user_canceled`；异源登录 URL 返回 `RESULT_CANCELED/invalid_request`。脱敏元数据保存在 `.work/login-flow-e2e-metadata.txt`。这些验收使用合成 Cookie，不代表真实 Apple 账号已经登录或网站已接受转移的登录态。浏览器底栏同时提供“取消登录”，只结束本次请求并回原 Activity Result，不读取 Cookie、不关闭已有浏览器标签。请求页登录模式的“继续在浏览器完成登录”按钮只复用当前标签，不重复发起读取。

登录按钮在首次自动切换到浏览器期间禁用，避免转场瞬间误触发读取；打开失败时解除禁用。完成按钮文案为“完成登录并返回”加上可选、已过滤的 `caller_display_name` 提示（缺省使用 PackageManager 的真实调用应用名，最多 32 个非控制字符）；提示只影响显示，不参与 caller 身份、权限或 Cookie 范围判断。

`CredentialLoginFlow` 在前轮为浏览器侧按钮/weak owner，当前已扩展为共用 Session owner；`ChromeTabbedActivity` 在既有 WindowMode 恢复之后独立附加按钮 hook，不改窗口逻辑。独立接收 fixture 增加“测试登录后返回”“测试未登录保留页面”“测试登录异源拒绝”。前轮触摸修复源码 Java/D8 与72项策略/回调离线回归通过；登录完成按钮和取消按钮已移除 `filterTouchesWhenObscured`，仍保留浏览器焦点、owner、可见性和请求范围校验。前轮合成十项协议实车回归及新登录流验收见上文；触摸修复包另完成真实Apple物理流程验收。

前轮合成包的普通凭据实车验收已通过：独立签名第三方收到普通/HttpOnly 合成 Cookie，值及属性一致；部分命中、其它站点、不匹配路径、匹配路径、不存在名称、空名称、HTTP 拒绝和用户取消均符合契约；浏览器进程未启动时，仅唤起交付页也可完成读取。`scripts/build-consumer.py`、`scripts/build-ui-check.py` 构建独立测试 APK，`scripts/test-credential-device.py --serial <已核验设备> --seed` 运行十项实车检查，仅保存结果元数据。前轮触摸修复包已完成72项离线策略／回调回归和真实Apple物理登录流程，未重复十项普通协议实车套件。

前轮触摸修复包已安装并核对设备哈希：SHA-256=`52f0b00fe602416fdd393830d6964570cd9d32a8df61852d53c2d314261e4ecf`，大小 `138771955` 字节；两份原生库均使用 Deflate 压缩。

前轮触摸修复包的真实Apple物理流程：保留原浏览器登录态覆盖安装触摸修复包后，用户点击可见完成按钮，凭据成功回到03地图；地图使用官方 Apple Music `/v1/me/storefront` 验证并显示已连接 `CN`。这证明真实登录凭据交接和官方账号验证通过；Apple Music 实际歌词与封面请求尚未单独验收。
这是绑定 Chromium 138 的本机试用改造层；分发时应保留 Cromite、Chromium 和第三方许可及提供适用的对应修改源码。
