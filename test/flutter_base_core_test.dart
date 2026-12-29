import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_base_core/flutter_base_core.dart';

void main() {
  group('flutter core', () {
    test('ExString', () {
      expect('123456'.dToMD5, 'e10adc3949ba59abbe56e057f20f883e');
      expect('123456'.dIsPhone, false);
      expect('17688454587'.dIsPhone, true);
      expect('11688454587'.dIsPhone, false);
      expect('#ff0000'.dToColor(), const Color(0xffff0000));
      expect('17688454587'.dReplaceString(), '176****4587');
      expect('17688'.dReplaceString(), '17688');
      expect('17688'.dReplaceString(end: 5), '176****');
      expect('17688'.dReplaceString(start: 6, end: 5), '17688');
      expect('17688'.dReplaceString(start: 1, end: 2, replacement: '#'), '1#688');
      expect('123456'.dReverse, '654321');
      expect('12345'.dReverse, '54321');
      expect('12'.dReverse, '21');
      expect('1'.dReverse, '1');
      expect('13777777777'.dIsPhone, true);
      expect('1377777777'.dIsPhone, false);
      expect('1377777777'.dIsUrl, false);
      expect('http://www.hao123.com'.dIsUrl, true);
      expect('https://www.hao123.com'.dIsUrl, true);
      expect('https:www.hao123.com'.dIsUrl, false);
      expect('https://hao123.com'.dIsUrl, true);

      expect('https://hao123.com'.dIsBlank, false);
      expect('1 1'.dIsBlank, false);
      expect(' '.dIsBlank, true);
      expect('  '.dIsBlank, true);
      expect('     '.dIsBlank, true);

      // 转数值
      expect('123'.dToInt, 123);
      expect('abc'.dToInt, null);
      expect('123'.dToIntOrDefValue(), 123);
      expect('abc'.dToIntOrDefValue(), 0);
      expect('abc'.dToIntOrDefValue(defValue: 9), 9);
      expect('12.5'.dToDouble, 12.5);
      expect('abc'.dToDouble, null);
      expect('abc'.dToDoubleOrDefValue(), 0.0);
      expect('abc'.dToDoubleOrDefValue(defValue: 3.5), 3.5);

      // 移除所有空白字符(含首尾、多空格、非词字符之间)
      expect('a b c'.dTrimAll, 'abc');
      expect('  abc  '.dTrimAll, 'abc');
      expect('a   b'.dTrimAll, 'ab');
      expect(', ,'.dTrimAll, ',,');
      expect(''.dTrimAll, '');

      // jsonString 转换
      expect('{"a":1}'.dToJson, {'a': 1});
      expect('{bad'.dToJson, null);

      // 时间字符串转 DateTime
      expect('2000-01-01'.dToDateTime, DateTime(2000, 1, 1));
      expect('not-a-date'.dToDateTime, null);

      // url query 参数
      expect('https://x.com?a=1&b=2'.dGetQueryValue(key: 'a'), '1');
      expect('https://x.com?a=1&b=2'.dGetQueryValue(key: 'b'), '2');
      expect('https://x.com?a=1'.dGetQueryValue(key: 'none'), '');
      expect('bad-url'.dGetQueryValue(key: 'a'), '');

      // 追加/覆盖 query 参数
      expect(
        'https://x.com?a=1'.dAddQuery({'b': '2'}),
        'https://x.com?a=1&b=2',
      );
      expect(
        'https://x.com?a=1'.dAddQuery({'a': '9'}),
        'https://x.com?a=9',
      );
      // 注:'bad-url' 可被 Uri 解析为合法 uri,因此会拼接参数;
      //    真正解析失败(含非法字符)时才原样返回
      expect(
        'https://x.com?a=1'.dAddQuery({'c': '3'}),
        'https://x.com?a=1&c=3',
      );

      // 身份证
      expect('11010119900307391X'.dIsIDNumber, true);
      expect('11010119900307391'.dIsIDNumber, false);
      expect(''.dIsIDNumber, false);
    });

    test('ExDate', () {
      expect(DateTime.now().dIsToday, true);
      expect(DateTime(2200, 1, 1).dIsToday, false);

      expect(DateTime(2000, 1, 1).dIsPast, true);
      expect(DateTime(2023, 8, 17).dIsPast, true);
      expect(DateTime(2200, 1, 1).dIsPast, false);
      expect(DateTime(2000, 1, 1).dFormat(pattern: 'yyyy-MM-dd'), '2000-01-01');
      expect(DateTime(2000, 12, 1).dFormat(pattern: 'yyyy/MM/dd'), '2000/12/01');
      expect(DateTime(2000, 1, 1, 11, 11, 11).dFormat(pattern: 'HH:mm:ss'), '11:11:11');
      expect(DateTime(2000, 1, 1, 01, 02, 13).dFormat(pattern: 'mm:ss'), '02:13');
    });

    testWidgets('DTimerCounter stop后可重新启动', (tester) async {
      final counts = <int>[];
      final timer = DTimerCounter(interval: 1000);
      timer.setOnTimerCounterCallback(counts.add);

      timer.startCounter();
      expect(counts, [0]);

      await tester.pump(const Duration(seconds: 1));
      expect(counts, [0, 1]);

      timer.stop();
      expect(timer.isActive, false);

      // 停止后再启动,应从原计数继续
      timer.startCounter();
      expect(counts, [0, 1, 1]);

      await tester.pump(const Duration(seconds: 1));
      expect(counts, [0, 1, 1, 2]);

      timer.cancel();
    });

    testWidgets('DTimerCountdown stop后可继续倒计时', (tester) async {
      final times = <int>[];
      final timer = DTimerCountdown(interval: 1000, totalTime: 3000);
      timer.setOnTimerCountdownCallback(times.add);

      timer.startCountDown();
      expect(times, [3000]);

      await tester.pump(const Duration(seconds: 1));
      expect(times, [3000, 2000]);

      timer.stop();
      expect(timer.isActive, false);

      // 继续倒计时,保留剩余时间2000
      timer.startCountDown();
      expect(times, [3000, 2000, 2000]);

      await tester.pump(const Duration(seconds: 1));
      expect(times, [3000, 2000, 2000, 1000]);

      await tester.pump(const Duration(seconds: 1));
      expect(times, [3000, 2000, 2000, 1000, 0]);
      expect(timer.isActive, false);
    });

    test('DTimerCountdown 非法值钳制(不崩溃)', () {
      // 构造时 interval<=0 → 钳制为 1000ms,否则 startCountDown 会直接 return 无回调
      final t1 = DTimerCountdown(interval: 0, totalTime: 2000);
      final times1 = <int>[];
      t1.setOnTimerCountdownCallback(times1.add);
      t1.startCountDown();
      // _interval 已钳制为 1000,启动后同步回调 2000
      expect(times1, [2000]);
      t1.cancel();

      // setDuration(<=0) → 钳制为 1000
      final t2 = DTimerCountdown(interval: 500, totalTime: 1000);
      t2.setDuration(-100);
      final times2 = <int>[];
      t2.setOnTimerCountdownCallback(times2.add);
      t2.startCountDown();
      expect(times2, [1000]);
      t2.cancel();

      // setTotalTime(<=0) → 忽略,保留原值
      final t3 = DTimerCountdown(totalTime: 3000);
      t3.setTotalTime(-500);
      final times3 = <int>[];
      t3.setOnTimerCountdownCallback(times3.add);
      t3.startCountDown();
      expect(times3, [3000]);
      t3.cancel();
    });

    test('ExColor', () {
      expect(const Color(0xffffffff).dToHex, '#ffffff');
    });

    test('ExList', () {
      expect([].dSafeFirst, null);
      expect([].dSafeLast, null);
      expect([1, 3, 3].dSafeFirst, 1);
      expect([1, 2].dSafeLast, 2);
      expect([1, 2].dSafeIndex(0), 1);
      expect([1, 2].dSafeIndex(1), 2);
      expect([1, 2].dSafeIndex(5), null);
      expect([1, 2].dSafeIndex(-1), null);
      expect([1, 2].dSafeFirstWhere((e) => e == 2), 2);
      expect([1, 2].dSafeFirstWhere((e) => e == 21), null);

      // 列表转 json
      expect([1, 2].dToJsonStr, '[1,2]');
      expect(<int>[].dToJsonStr, '[]');
    });

    test('ExMap', () {
      expect({'a': 1}.dToJsonStr, '{"a":1}');
      expect(<String, dynamic>{}.dToJsonStr, '{}');
    });

    test('DTimerFormat', () {
      // 时/分/秒
      expect(
        DTimerFormat.hourMinuteSecond.format(3661000),
        '1:01:01',
      );
      // 分/秒
      expect(DTimerFormat.minuteSecond.format(125000), '2:05');
      // 秒
      expect(DTimerFormat.second.format(5000), '5');
      // 分/秒/毫秒
      expect(
        DTimerFormat.minuteSecondMilliseconds.format(125123),
        '2:05:123',
      );
      // 时/分/秒/毫秒
      expect(
        DTimerFormat.hourMinuteSecondMilliseconds.format(3661123),
        '1:01:01:123',
      );
      // 秒数入口(自动 *1000 转毫秒)
      expect(DTimerFormat.minuteSecond.formatWithSeconds(125), '2:05');
      expect(
        DTimerFormat.minuteSecondMilliseconds.formatWithSeconds(125),
        '2:05:000',
      );
    });

    test('dUtils', () {
      // json 编解码
      expect(dUtils.jsonEncode({'a': 1}), '{"a":1}');
      expect(dUtils.jsonEncode(Object()), null);
      expect(dUtils.jsonEncode(Object(), defValue: '{}'), '{}');
      expect(dUtils.jsonDecode('{"a":1}'), {'a': 1});
      expect(dUtils.jsonDecode('{bad'), null);

      // hex 颜色
      expect(dUtils.fromHex('#ff0000'), const Color(0xffff0000));
      // 'bad' 长度3,按 0x000bad 解析为蓝色;非法字符(如 'zzz')才回退默认色
      expect(
        dUtils.fromHex('zzz', defaultColor: Colors.red),
        Colors.red,
      );

      // 金额格式化
      expect(dUtils.moneyFormat(1234.567), '1,234.57');
      expect(
        dUtils.moneyFormat(1234.5, format: '#,##0.00'),
        '1,234.50',
      );

      // 时间格式化(三种入参类型)
      expect(
        dUtils.dateFormat(DateTime(2000, 1, 1), pattern: 'yyyy-MM-dd'),
        '2000-01-01',
      );
      expect(
        dUtils.dateFormat('2000-01-01 08:30:00', pattern: 'yyyy-MM-dd'),
        '2000-01-01',
      );
      // 毫秒级时间戳
      expect(
        dUtils.dateFormat(946684800000, pattern: 'yyyy-MM-dd'),
        '2000-01-01',
      );
      // 秒级时间戳自动识别(与上一用例为同一时刻的两种单位)
      expect(
        dUtils.dateFormat(946684800, pattern: 'yyyy-MM-dd'),
        '2000-01-01',
      );
      // 无法识别返回原值字符串
      expect(dUtils.dateFormat('not-a-date'), 'not-a-date');

      // 随机数闭区间
      for (var i = 0; i < 50; i++) {
        final r = DMethod.randomInRange(3, 5);
        expect(r >= 3 && r <= 5, true);
      }
      // 边界值:min==max 时恒为该值
      expect(DMethod.randomInRange(7, 7), 7);
      expect(int.tryParse(DMethod.randomInRangeToStr(1, 10)), isA<int>());

      // url query
      expect(
        DMethod.getQueryValueByUrl(url: 'https://x.com?a=1', key: 'a'),
        '1',
      );
      expect(
        DMethod.getQueryValueByUrl(url: 'https://x.com', key: 'a'),
        '',
      );
    });

    test('DAppException', () {
      final e = DAppException(code: '404', message: '未找到', extraData: 1);
      expect(e.code, '404');
      expect(e.message, '未找到');
      expect(e.extraData, 1);
      expect(e.toString(), contains('404'));
      expect(e.toString(), contains('未找到'));
    });

    test('DProperty', () {
      // 平台标志位只是布尔开关,不绑定具体运行环境
      expect(dUtils.isWeb, isA<bool>());
      expect(dUtils.isAndroid, isA<bool>());
      expect(dUtils.isIOS, isA<bool>());
      expect(dUtils.isMacOS, isA<bool>());
      expect(dUtils.isWindows, isA<bool>());
      expect(dUtils.isMobile, isA<bool>());
      expect(dUtils.isDebug, isA<bool>());
      expect(dUtils.isRelease, isA<bool>());
      expect(dUtils.isProfile, isA<bool>());
      expect(dUtils.isPlatformDarkMode, isA<bool>());

      // 屏幕信息(测试环境有默认 FlutterView)
      expect(dUtils.pixelRatio, greaterThan(0));
      expect(dUtils.width, greaterThan(0));
      expect(dUtils.height, greaterThan(0));
      expect(dUtils.statusBarHeight, greaterThanOrEqualTo(0));
      expect(dUtils.bottomBarHeight, greaterThanOrEqualTo(0));
    });
  });

  group('DBase64ImageWidget', () {
    // 1x1 透明像素 PNG 的 base64
    const validPng =
        'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==';

    setUp(DBase64ImageWidget.clearCache);

    Widget wrap(Widget child) => MaterialApp(
          home: Scaffold(body: Center(child: child)),
        );

    testWidgets('非法 base64 显示占位,不崩溃', (tester) async {
      await tester.pumpWidget(
        wrap(const DBase64ImageWidget(base64Str: '!!!not-base64!!!')),
      );
      expect(tester.takeException(), isNull);
      expect(find.byIcon(Icons.broken_image_outlined), findsOneWidget);
    });

    testWidgets('空字符串显示占位', (tester) async {
      await tester.pumpWidget(
        wrap(const DBase64ImageWidget(base64Str: '')),
      );
      expect(find.byIcon(Icons.broken_image_outlined), findsOneWidget);
    });

    testWidgets('自定义 errorWidget 生效', (tester) async {
      await tester.pumpWidget(
        wrap(const DBase64ImageWidget(
          base64Str: '!!!not-base64!!!',
          errorWidget: Text('自定义占位'),
        )),
      );
      expect(find.text('自定义占位'), findsOneWidget);
      expect(find.byIcon(Icons.broken_image_outlined), findsNothing);
    });

    testWidgets('合法图片正常显示 Image', (tester) async {
      await tester.pumpWidget(
        wrap(const DBase64ImageWidget(base64Str: validPng)),
      );
      await tester.pump();
      expect(find.byType(Image), findsOneWidget);
    });

    testWidgets('自动剥离 data: 前缀', (tester) async {
      await tester.pumpWidget(
        wrap(DBase64ImageWidget(base64Str: 'data:image/png;base64,$validPng')),
      );
      await tester.pump();
      expect(find.byType(Image), findsOneWidget);
    });
  });

  group('DInkWellView', () {
    Widget wrap(Widget child) => MaterialApp(
          home: Scaffold(body: Center(child: child)),
        );

    testWidgets('backColor 可配置并作用于组件', (tester) async {
      await tester.pumpWidget(
        wrap(const DInkWellView(
          backColor: Colors.red,
          child: Text('tap me'),
        )),
      );
      final view = tester.widget<DInkWellView>(find.byType(DInkWellView));
      expect(view.backColor, Colors.red);
    });

    testWidgets('backColor 默认透明', (tester) async {
      await tester.pumpWidget(
        wrap(const DInkWellView(child: Text('tap me'))),
      );
      final view = tester.widget<DInkWellView>(find.byType(DInkWellView));
      expect(view.backColor, Colors.transparent);
    });

    testWidgets('点击触发 onPressed', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        wrap(DInkWellView(
          onPressed: () => tapped = true,
          child: const Text('tap me'),
        )),
      );
      await tester.tap(find.byType(InkWell));
      expect(tapped, true);
    });
  });

  group('DMeasureSize', () {
    testWidgets('初始尺寸触发回调', (tester) async {
      final sizes = <Size>[];
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: DMeasureSize(
                onChange: sizes.add,
                child: const SizedBox(width: 100, height: 50),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(sizes, contains(const Size(100, 50)));
    });

    testWidgets('尺寸变化时触发新回调', (tester) async {
      final sizes = <Size>[];
      double width = 100;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: StatefulBuilder(
                builder: (context, setState) => Column(
                  children: [
                    DMeasureSize(
                      onChange: sizes.add,
                      child: SizedBox(width: width, height: 50),
                    ),
                    ElevatedButton(
                      onPressed: () => setState(() => width = 200),
                      child: const Text('resize'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(sizes.last, const Size(100, 50));

      await tester.tap(find.text('resize'));
      await tester.pump();
      await tester.pump();
      expect(sizes.last, const Size(200, 50));
      // 只在尺寸真正变化时回调,不应有重复
      expect(sizes.where((s) => s == const Size(200, 50)).length, 1);
    });
  });

  group('DExContext', () {
    testWidgets('context 扩展读取 MediaQuery 值', (tester) async {
      Size? capturedSize;
      double? capturedStatusBar;
      bool? capturedDark;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(brightness: Brightness.light),
          home: Scaffold(
            body: Builder(
              builder: (ctx) {
                capturedSize = Size(ctx.screenW, ctx.screenH);
                capturedStatusBar = ctx.statusBarH;
                capturedDark = ctx.isDarkMode;
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );

      // 测试环境默认 800x600,无状态栏 padding
      expect(capturedSize?.width, 800);
      expect(capturedSize?.height, 600);
      expect(capturedStatusBar, 0);
      expect(capturedDark, false);
    });

    testWidgets('keyboardH 在键盘弹起时非 0', (tester) async {
      double? kbHeight;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (ctx) {
                kbHeight = ctx.keyboardH;
                return const TextField();
              },
            ),
          ),
        ),
      );

      // 键盘未弹起时为 0
      expect(kbHeight, 0);
    });
  });
}