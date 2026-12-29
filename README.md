# flutter_base_core

Flutter 基础库:通用工具、类型扩展、定时器、常用组件。

## 特性

* 全局工具实例 `dUtils`:平台判断、设备信息、JSON、时间/金额格式化
* 类型扩展:String / List / Map / DateTime / Color / BuildContext
* 定时器:正向计时 `DTimerCounter`、倒计时 `DTimerCountdown`、时间格式化 `DTimerFormat`
* 组件:水波纹点击、base64 图片、保活、Sliver 头部、尺寸测量
* 异常:`DAppException`

## 安装

在 `pubspec.yaml` 中添加:

```yml
dependencies:
  flutter_base_core: 0.0.6
```

```dart
import 'package:flutter_base_core/flutter_base_core.dart';
```

---

## 1. 全局工具实例 `dUtils`

聚合平台信息(`DProperty`)与通用方法(`DMethod`),无需 context。

### 1.1 平台与设备信息

```dart
dUtils.isWeb          // 是否 Web 环境
dUtils.isDebug        // 是否调试模式
dUtils.isProfile     // 是否性能模式
dUtils.isRelease     // 是否发布模式
dUtils.isIOS         // 是否 iOS
dUtils.isAndroid    // 是否 Android
dUtils.isMacOS      // 是否 macOS
dUtils.isWindows    // 是否 Windows
dUtils.isPlatformDarkMode // 是否暗黑模式

dUtils.width          // 屏幕宽度(FlutterView 原始值)
dUtils.height         // 屏幕高度
dUtils.pixelRatio     // 像素密度
dUtils.statusBarHeight // 状态栏高度
dUtils.bottomBarHeight // 底部安全区(Home Indicator)
```

> 布局推荐用下面的 `context.screenW` 等基于 MediaQuery 的准确值,`dUtils.width` 仅用于拿不到 context 的场景。

### 1.2 通用方法

```dart
// JSON(失败兜底)
dUtils.jsonEncode({'a': 1});              // '{"a":1}'
dUtils.jsonDecode('{"a":1}');             // {a: 1}
dUtils.jsonEncode(badObject, defValue: '{}'); // 失败返回 '{}'

// hex 颜色
dUtils.fromHex('#ff0000');                // Color(0xffff0000)
dUtils.fromHex('#bad', defaultColor: Colors.grey); // 解析失败兜底

// 金额格式化
dUtils.moneyFormat(1234567.8);            // '1,234,567.80'

// 时间格式化(自动识别 DateTime / 秒级时间戳 / 毫秒时间戳 / 字符串)
dUtils.dateFormat(1704067200);            // 2024-01-01 00:00:00(秒级)
dUtils.dateFormat(1704067200000);          // 2024-01-01 00:00:00(毫秒级)
dUtils.dateFormat(DateTime.now(), pattern: 'yyyy/MM/dd');

// 强制退出应用(Web 为空实现)
dUtils.forceExitApp();
```

### 1.3 静态工具方法

```dart
DMethod.randomInRange(1, 100);            // 闭区间随机整数,含边界
DMethod.randomInRangeToStr(1, 100);       // 同上,返回字符串
DMethod.getQueryValueByUrl(url: 'https://a.com?x=1', key: 'x'); // '1'
```

---

## 2. BuildContext 扩展(推荐用于布局)

基于 `MediaQuery`,已扣分屏 / AppBar / 键盘 / SafeArea。

```dart
@override
Widget build(BuildContext context) {
  final w = context.screenW;         // 当前可用宽度
  final h = context.screenH;         // 当前可用高度
  final top = context.statusBarH;    // 状态栏(当前 widget 视角)
  final bottom = context.bottomBarH; // 底部安全区
  final kb = context.keyboardH;      // 键盘高度(弹起时非 0)
  final dark = context.isDarkMode;   // 暗黑模式
  return SizedBox(width: w, height: h - top - kb);
}
```

---

## 3. 类型扩展

### 3.1 String(`DExString`)

```dart
'  '.dIsBlank;                  // true(去除空白后是否为空)

// 转换
'12'.dToInt;                    // 12
'12'.dToIntOrDefValue(defValue: 0); // 12
'abc'.dToInt;                   // null
'3.14'.dToDouble;               // 3.14

// hex -> Color
'#ff0000'.dToColor();           // Color(0xffff0000)

// MD5
'123456'.dToMD5;                // e10adc3949ba59abbe56e057f20f883e

// 正则
'13800138000'.dIsPhone;         // true
'https://a.com'.dIsUrl;         // true
'11010119900307775X'.dIsIDNumber; // true

// 字符串处理
'hello world'.dTrimAll;         // 'helloworld'(移除所有空白)
'hello'.dReverse;               // 'olleh'
'张三****'.dReplaceString(start: 2, end: 4, replacement: '**'); // 脱敏

// JSON / 时间
'{"a":1}'.dToJson;              // {a: 1}
'2024-01-01'.dToDateTime;       // DateTime

// URL query
'https://a.com?x=1&y=2'.dGetQueryValue(key: 'x'); // '1'
'https://a.com?x=1'.dAddQuery({'y': '2'}); // 'https://a.com?x=1&y=2'
```

### 3.2 List(`DExList`)

```dart
[1, 2, 3].dSafeFirst;           // 1(空列表返回 null,不抛异常)
[1, 2, 3].dSafeLast;            // 3
[1, 2, 3].dSafeIndex(5);        // null(越界返回 null)
[1, 2, 3].dSafeFirstWhere((e) => e > 2); // 3
[1, 2, 3].dToJsonStr;           // '[1,2,3]'
```

### 3.3 Map(`DExMap`)

```dart
{'a': 1}.dToJsonStr;            // '{"a":1}'
```

### 3.4 DateTime(`DExDate`)

```dart
DateTime.now().dIsToday;        // true
DateTime.now().dIsPast;         // false
DateTime.now().dFormat(pattern: 'yyyy/MM/dd'); // '2024/01/01'
DateTime.now().dToDateStr;      // '2024-01-01'
DateTime.now().dToTimeStr;      // '2024-01-01 12:00:00'
```

### 3.5 Color(`DExColor`)

```dart
Colors.red.dToHex;              // '#ff0000'
```

---

## 4. 定时器

### 4.1 正向计时 `DTimerCounter`

从 0 开始累加,可暂停/继续。

```dart
final timer = DTimerCounter(interval: 1000); // 每秒计数一次
timer.setOnTimerCounterCallback((count) {
  print('已计时: $count 秒');
});
timer.startCounter();   // 启动
timer.stop();           // 暂停(保留当前计数)
timer.startCounter();   // 从暂停处继续
timer.reset();          // 计数归零并停止
timer.cancel();         // 彻底取消,不可再启动
```

### 4.2 倒计时 `DTimerCountdown`

从总时间递减,支持秒/毫秒两种设置方式。

```dart
final timer = DTimerCountdown(interval: 1000, totalTime: 60000); // 60 秒倒计时
timer.setOnTimerCountdownCallback((millisUntilFinished) {
  print('剩余: ${millisUntilFinished}ms');
});
timer.startCountDown();

// 也可后续动态设置
timer.setDurationFromSecond(1);    // 间隔 1 秒
timer.setTotalTimeWithSecond(30);  // 总时长 30 秒

timer.stop();            // 暂停,保留剩余时间
timer.startCountDown();  // 继续倒计时
timer.cancel();          // 彻底取消
```

### 4.3 时间格式化 `DTimerFormat`

配合倒计时回调使用,把毫秒格式化为展示文本。

```dart
final ms = 65000; // 65 秒

DTimerFormat.hourMinuteSecond.format(ms);      // '0:01:05'
DTimerFormat.minuteSecond.format(ms);           // '01:05'
DTimerFormat.second.format(ms);                // '65'
DTimerFormat.minuteSecondMilliseconds.format(ms); // '01:05:000'
DTimerFormat.hourMinuteSecondMilliseconds.format(ms); // '0:01:05:000'

// 直接传秒数
DTimerFormat.minuteSecond.formatWithSeconds(65); // '01:05'
```

---

## 5. 组件

### 5.1 水波纹点击 `DInkWellView`

```dart
DInkWellView(
  onPressed: () => print('clicked'),
  backColor: Colors.blue.withOpacity(0.1), // 背景色(作用于水波纹表面)
  borderRadius: BorderRadius.circular(8),
  child: const Text('点击我'),
)
```

### 5.2 Base64 图片 `DBase64ImageWidget`

自动剥离 `data:image/xxx;base64,` 前缀;非法 base64 显示占位,不崩溃;解码结果自动缓存。

```dart
DBase64ImageWidget(
  base64Str: 'data:image/png;base64,iVBOR...',
  width: 100,
  height: 100,
  fit: BoxFit.cover,
  errorWidget: const Icon(Icons.error), // 可选自定义占位
)

// 内存紧张时手动清缓存
DBase64ImageWidget.clearCache();
```

### 5.3 页面保活 `DKeepAliveWrapper`

```dart
DKeepAliveWrapper(
  keepAlive: true,
  child: const MyPage(),
)
```

### 5.4 Sliver 头部 `DSliverHeaderDelegate`

```dart
// 固定高度
DSliverHeaderDelegate.fixedHeight(
  height: 60,
  child: Container(color: Colors.grey, child: const Text('Header')),
)

// 可伸缩高度
DSliverHeaderDelegate(
  maxHeight: 200,
  minHeight: 60,
  child: Container(...),
)

// 自定义 builder(可拿 shrinkOffset 做渐变)
DSliverHeaderDelegate.builder(
  maxHeight: 200,
  minHeight: 60,
  builder: (context, shrinkOffset, overlapsContent) {
    return Opacity(opacity: 1 - shrinkOffset / 200, child: ...);
  },
)
```

### 5.5 尺寸测量 `DMeasureSize`

在 layout 阶段检测子组件尺寸变化,仅当大小真正改变时才回调。

```dart
DMeasureSize(
  onChange: (size) => print('尺寸变了: $size'),
  child: Container(width: 100, height: 50),
)
```

---

## 6. 异常 `DAppException`

```dart
throw DAppException(
  code: 'NETWORK_ERROR',
  message: '网络请求失败',
  extraData: {'url': 'https://...'},
);

// toString() 输出:
// DAppException{code: NETWORK_ERROR, message: 网络请求失败, extraData: {url: https://...}}
```

---

## 7. MD5 `DMd5Util`

```dart
DMd5Util.hash('123456');              // e10adc3949ba59abbe56e057f20f883e
DMd5Util.hashBytes(utf8.encode('xxx')); // 对字节数组计算
```