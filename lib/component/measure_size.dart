import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// 测量子组件大小
///
/// 在 layout 阶段检测尺寸变化,仅当大小真正改变时才触发 [onChange] 回调,
/// 不会在每次 build 时无谓地注册帧回调
class DMeasureSize extends SingleChildRenderObjectWidget {
  /// 大小变化时的回调
  final void Function(Size) onChange;

  const DMeasureSize({
    super.key,
    required this.onChange,
    required Widget child,
  }) : super(child: child);

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _MeasureSizeRenderBox(onChange);

  @override
  void updateRenderObject(
      BuildContext context, RenderProxyBox renderObject) {
    (renderObject as _MeasureSizeRenderBox).onChange = onChange;
  }
}

class _MeasureSizeRenderBox extends RenderProxyBox {
  void Function(Size) onChange;
  Size? _oldSize;

  _MeasureSizeRenderBox(this.onChange);

  @override
  void performLayout() {
    super.performLayout();
    // 仅当尺寸真正变化时才调度一次帧末回调,避免 build 频繁触发
    if (size != _oldSize) {
      _oldSize = size;
      // 延迟到帧末回调,避免在 layout 阶段直接触发 setState 等操作
      WidgetsBinding.instance.addPostFrameCallback((_) {
        onChange(size);
      });
    }
  }
}