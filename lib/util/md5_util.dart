import 'dart:convert';

import 'package:crypto/crypto.dart';

/// MD5 工具类
class DMd5Util {
  /// 计算字符串的 MD5,返回32位小写十六进制字符串
  static String hash(String input) {
    return md5.convert(utf8.encode(input)).toString();
  }

  /// 计算字节数组的 MD5,返回32位小写十六进制字符串
  static String hashBytes(List<int> bytes) {
    return md5.convert(bytes).toString();
  }
}