import 'dart:convert';

import 'package:flutter/material.dart';

/// base64 图片组件
class DBase64ImageWidget extends StatelessWidget {
  final String base64Str;
  final double? width;
  final double? height;
  final BoxFit? fit;

  /// 构造函数
  const DBase64ImageWidget({super.key, required this.base64Str, this.width, this.height, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    // 去掉可能存在的 data:image/png;base64, 头
    final cleanedBase64 = base64Str.split(',').last;

    // 转成 Uint8List
    final bytes = base64Decode(cleanedBase64);
    return Image.memory(bytes, fit: fit, width: width, height: height);
  }
}
