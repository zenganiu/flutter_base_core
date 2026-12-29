import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

/// base64 图片组件
///
/// - 自动去除 `data:image/xxx;base64,` 前缀
/// - 非法 base64 或损坏的图片数据时显示占位组件,不抛异常
/// - 已解码的字节按 base64 内容缓存,避免列表滚动/重复 build 时重复解码
class DBase64ImageWidget extends StatelessWidget {
  final String base64Str;
  final double? width;
  final double? height;
  final BoxFit? fit;

  /// 解码失败时的自定义占位组件;不传则显示默认灰色 broken-image 占位
  final Widget? errorWidget;

  const DBase64ImageWidget({
    super.key,
    required this.base64Str,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.errorWidget,
  });

  /// base64 内容 -> 解码后的字节缓存
  static final Map<String, Uint8List> _bytesCache = {};

  /// 缓存条目上限,超过后整体清空,避免大图片长期占用内存
  static const int _cacheMaxEntries = 200;

  /// 清除全部解码缓存(仅在内存紧张或测试时调用)
  static void clearCache() => _bytesCache.clear();

  /// 解码 base64;非法输入返回 null,不抛异常
  Uint8List? _decode() {
    final cleaned = base64Str.split(',').last.trim();
    if (cleaned.isEmpty) return null;

    final cached = _bytesCache[cleaned];
    if (cached != null) return cached;

    try {
      final bytes = base64Decode(cleaned);
      if (_bytesCache.length >= _cacheMaxEntries) _bytesCache.clear();
      return _bytesCache[cleaned] = bytes;
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bytes = _decode();

    if (bytes == null) {
      return _placeholder();
    }

    return Image.memory(
      bytes,
      fit: fit,
      width: width,
      height: height,
      errorBuilder: (context, error, stackTrace) => _placeholder(),
    );
  }

  Widget _placeholder() {
    return SizedBox(
      width: width,
      height: height,
      child: errorWidget ?? const _DefaultErrorPlaceholder(),
    );
  }
}

/// 默认占位:灰底 + broken image 图标
class _DefaultErrorPlaceholder extends StatelessWidget {
  const _DefaultErrorPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: Color(0x14000000),
      child: Center(
        child: Icon(
          Icons.broken_image_outlined,
          size: 24,
          color: Colors.grey,
        ),
      ),
    );
  }
}