import 'package:flutter/material.dart';

/// 基于 [BuildContext] 的屏幕尺寸便捷扩展
///
/// 与 [dUtils] 的区别:这里读取的是 `MediaQuery` 传播下来的值,
/// 已扣除分屏、键盘、AppBar、SafeArea 等系统 inset,
/// 适用于页面 build 阶段做布局
extension DExContext on BuildContext {
  /// 当前可用区域宽度(已扣分屏/AppBar/键盘)
  double get screenW => MediaQuery.sizeOf(this).width;

  /// 当前可用区域高度(已扣分屏/AppBar/键盘)
  double get screenH => MediaQuery.sizeOf(this).height;

  /// 像素密度
  double get pixelRatio => MediaQuery.devicePixelRatioOf(this);

  /// 顶部状态栏高度(当前 widget 视角,已被 AppBar/SafeArea 扣除过)
  double get statusBarH => MediaQuery.paddingOf(this).top;

  /// 底部安全区高度(Home Indicator 等)
  double get bottomBarH => MediaQuery.paddingOf(this).bottom;

  /// 键盘高度(viewInsets.bottom,键盘弹起时非 0)
  double get keyboardH => MediaQuery.viewInsetsOf(this).bottom;

  /// 当前是否为暗黑模式
  bool get isDarkMode => MediaQuery.platformBrightnessOf(this) == Brightness.dark;
}