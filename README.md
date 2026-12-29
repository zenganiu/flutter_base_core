# flutter_base_core
Flutter基础库

## 特性

* 常用常量封装/类型扩展
* 基础组件
* 常用工具

## 安装
在 `pubspec.yaml` 中添加
```yml
dependencies:
  flutter_base_core: 0.0.1
```

## 使用

* 常用常量
```dart

// 导入
import 'package:flutter_base_core/flutter_base_core.dart';

dUtils.width // 屏幕宽度
dUtils.height // 屏幕高度
dUtils.pixelRatio // 像素密度
dUtils.statusBarHeight // 顶部状态栏高度
dUtils.bottomBarHeight // 底部安全区域高度
dUtils.isDebug // 是否是调试模式
dUtils.isProfile // 是否是性能模式
dUtils.isRelease // 是否是正式模式
dUtils.isIOS // 是否iOS平台
dUtils.isAndroid // 是否Android平台
dUtils.isMacOS // 是否MacOS平台
dUtils.isWindows // 是否Windows平台
dUtils.isPlatformDarkMode // 是否暗黑模式

```

* 扩展(Extension)