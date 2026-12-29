import 'dart:convert' as convert;
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_base_core/extension/ex_date.dart';
import 'package:flutter_base_core/extension/ex_string.dart';
import 'package:intl/intl.dart';

import 'exit_stub.dart' if (dart.library.io) 'dart:io';

/// 全局共享的随机数生成器,避免每次调用新建实例导致同毫秒内取值重复
final _rng = Random();

/// 通用工具方法集合
mixin DMethod {
  /// 强制退出应用
  ///
  /// Web 平台为空实现(浏览器无法主动退出),仅 native 生效
  void forceExitApp() => exit(0);

  /// 对象转换为json字符串
  ///
  /// 转换失败时返回 [defValue]
  ///
  /// [value] 待转换的对象
  /// [defValue] 转换失败时的默认返回值
  String? jsonEncode(Object? value, {String? defValue}) {
    try {
      final res = convert.jsonEncode(value);
      return res;
    } catch (e) {
      return defValue;
    }
  }

  /// 解码json字符串为对象
  ///
  /// 解码失败时返回 null
  ///
  /// [value] 待解码的json字符串
  dynamic jsonDecode(String value) {
    try {
      final res = convert.jsonDecode(value);
      return res;
    } catch (e) {
      return null;
    }
  }

  /// hex颜色字符串转换为Color对象
  ///
  /// [hex] hex颜色值，如 '#ffffff'
  /// [defaultColor] 转换失败时的默认颜色，默认为黑色
  Color fromHex(String hex, {Color defaultColor = Colors.black}) {
    return hex.dToColor(defaultColor: defaultColor);
  }

  /// 格式化金额
  ///
  /// [amount] 金额数值
  /// [format] 格式化模式，默认 '#,##0.00'
  String moneyFormat(double amount, {String format = "#,##0.00"}) {
    NumberFormat fm = NumberFormat(format);
    return fm.format(amount);
  }

  /// 格式化时间
  ///
  /// 支持传入 [DateTime]、时间戳(int)或可解析的时间字符串,
  /// 无法识别时返回传入值的字符串形式
  ///
  /// int 类型入参会自动区分秒级与毫秒级时间戳(现实中秒级约 1.7e9、
  /// 毫秒级约 1.7e12,二者在 1e11 处无实际交集),无需调用方关心单位
  ///
  /// [dateTime] 待格式化的时间
  /// [pattern] 格式化模式，默认 'yyyy-MM-dd HH:mm:ss'
  String dateFormat(dynamic dateTime, {String pattern = 'yyyy-MM-dd HH:mm:ss'}) {
    var fm = dateTime.toString();
    if (dateTime is String) {
      final date = DateTime.tryParse(dateTime);
      if (date != null) {
        return date.dFormat(pattern: pattern);
      }
    } else if (dateTime is DateTime) {
      return dateTime.dFormat(pattern: pattern);
    } else if (dateTime is int) {
      final ts = dateTime;
      // 绝对值小于 1e11 视为秒级时间戳,其余视为毫秒级
      final ms = ts.abs() < 100000000000 ? ts * 1000 : ts;
      final date = DateTime.fromMillisecondsSinceEpoch(ms);
      return date.dFormat(pattern: pattern);
    }
    return fm;
  }

  /// 获取指定闭区间内的随机整数
  ///
  /// 结果包含 [min] 和 [max];若二者顺序颠倒会自动交换,不抛异常
  ///
  /// [min] 最小值
  /// [max] 最大值
  static int randomInRange(int min, int max) {
    final lo = min <= max ? min : max;
    final hi = min <= max ? max : min;
    return lo + _rng.nextInt(hi - lo + 1);
  }

  /// 获取指定闭区间内的随机整数的字符串形式
  ///
  /// [min] 最小值
  /// [max] 最大值
  static String randomInRangeToStr(int min, int max) {
    return '${randomInRange(min, max)}';
  }

  /// 获取url中的query参数值
  ///
  /// 参数不存在时返回空字符串
  ///
  /// [url] 请求地址
  /// [key] 参数名
  static String getQueryValueByUrl({required String url, required String key}) {
    return url.dGetQueryValue(key: key);
  }
}