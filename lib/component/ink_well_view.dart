import 'package:flutter/material.dart';

/// 水波纹点击组件
class DInkWellView extends StatelessWidget {
  /// 子组件
  final Widget child;

  /// 点击事件
  final void Function()? onPressed;

  /// 倒角
  final BorderRadius borderRadius;

  /// splashColor
  final Color splashColor;

  /// highlightColor
  final Color highlightColor;

  /// 背景色(作用于水波纹表面),默认透明
  final Color backColor;

  /// width
  final double? width;

  /// height
  final double? height;

  /// 构造函数
  const DInkWellView({
    super.key,
    required this.child,
    this.onPressed,
    this.borderRadius = const BorderRadius.all(Radius.circular(0)),
    this.splashColor = const Color(0xffeeeeee),
    this.highlightColor = const Color(0xffeeeeee),
    this.backColor = Colors.transparent,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        children: [
          child,
          Positioned.fill(
            child: Material(
              type: MaterialType.transparency,
              borderRadius: borderRadius,
              child: Ink(
                color: backColor,
                child: InkWell(
                  splashColor: splashColor.withAlpha(200),
                  highlightColor: Colors.transparent,
                  borderRadius: borderRadius,
                  onTap: onPressed,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}