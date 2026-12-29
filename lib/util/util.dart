import 'package:flutter_base_core/util/method.dart';
import 'package:flutter_base_core/util/property.dart';

class _InnerUtil with DMethod, DProperty {}

/// 全局工具实例,聚合 [DMethod] 与 [DProperty]
final dUtils = _InnerUtil();