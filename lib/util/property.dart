import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';

mixin DProperty {
  /// 是否是性能模式
  bool get isProfile => kProfileMode;

  /// 是否是调试模式
  bool get isDebug => kDebugMode;

  /// 是否是发布模式
  bool get isRelease => kReleaseMode;

  /// 是否web
  bool get isWeb => kIsWeb;

  /// 是否运行在iOS平台(含移动浏览器)
  bool get isIOS => defaultTargetPlatform == TargetPlatform.iOS;

  /// 是否运行在Android平台(含移动浏览器)
  bool get isAndroid => defaultTargetPlatform == TargetPlatform.android;

  /// 是否运行在MacOS平台(含桌面浏览器)
  bool get isMacOS => defaultTargetPlatform == TargetPlatform.macOS;

  /// 是否运行在Windows平台(含桌面浏览器)
  bool get isWindows => defaultTargetPlatform == TargetPlatform.windows;

  /// 是否移动端 iOS/Android
  bool get isMobile => isAndroid || isIOS;

  /// PlatformDispatcher
  PlatformDispatcher get dispatcher => PlatformDispatcher.instance;

  /// FlutterView,未来可能会支持多个窗口。但现在默认只有一个窗口
  ///
  /// 注意:这是全局 FlutterView 的原始尺寸,分屏/多窗口/键盘场景下不准。
  /// 页面布局请优先使用 `BuildContext` 扩展(见 `DExContext`)
  ui.FlutterView get view => dispatcher.views.first;

  /// 像素密度(全局参考值)
  double get pixelRatio => view.devicePixelRatio;

  /// 屏幕大小
  ///
  /// 这是 FlutterView 原始尺寸,分屏/键盘/多窗口场景下不准,
  /// 布局请用 `MediaQuery.of(context).size`
  ui.Size get size => view.physicalSize / pixelRatio;

  /// 屏幕宽度
  ///
  /// 这是 FlutterView 原始尺寸,分屏/键盘/多窗口场景下不准,
  /// 布局请用 `MediaQuery.of(context).size.width`
  double get width => size.width;

  /// 屏幕高度
  ///
  /// 这是 FlutterView 原始尺寸,分屏/键盘/多窗口场景下不准,
  /// 布局请用 `MediaQuery.of(context).size.height`
  double get height => size.height;

  /// 顶部状态栏高度
  ///
  /// 这是 FlutterView 原始尺寸,分屏/键盘/多窗口场景下不准,
  /// 布局请用 `MediaQuery.of(context).padding.top`
  double get statusBarHeight => view.padding.top / pixelRatio;

  /// 底部安全区域高度
  ///
  /// 这是 FlutterView 原始尺寸,分屏/键盘/多窗口场景下不准,
  /// 布局请用 `MediaQuery.of(context).padding.bottom`
  double get bottomBarHeight => view.padding.bottom / pixelRatio;

  /// 是否暗黑模式
  bool get isPlatformDarkMode => (dispatcher.platformBrightness == ui.Brightness.dark);
}