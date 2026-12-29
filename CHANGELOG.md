## 0.0.6

* 修复 DTimerCounter/DTimerCountdown `stop()`/`reset()` 后无法重新启动的状态机 bug
* 修复 DTimerCountdown 尾部回调泄漏(停止后旧延时回调仍误触发)
* 手写 MD5 实现替换为官方 `crypto` 包,移除错误死代码
* Web 兼容性:`Platform` 判断改用 `defaultTargetPlatform`,`exit` 改条件导入,Web 端可正常编译
* 命名统一:`ExDTimerFormat` -> `DExTimerFormat`、`MD5Util` -> `DMd5Util`、`DUtils` -> `dUtils`
* 修复 `randomInRange` 同一毫秒重复同值问题(共享 Random),并防御 `max < min`
* 修复 `dTrimAll` 删不干净问题(原正则 `\b` 边界错误)
* `dateFormat` 的 int 入参自动识别秒/毫秒时间戳
* `DBase64ImageWidget` 增加非法 base64 容错与解码缓存
* `DInkWellView.backColor` 改为可配置参数
* `DTimerCountdown` 去掉自相矛盾的 `assert`,统一运行时钳制
* `DMeasureSize` 改用 `RenderProxyBox`,避免每次 build 注册帧回调
* 新增 `DExContext`(BuildContext 扩展):`screenW`/`screenH`/`statusBarH`/`keyboardH` 等基于 MediaQuery 的准确尺寸
* 补全导出:`property`/`base64_image_widget`/`method`/`md5_util`/`ex_context`
* 修正 pubspec flutter 约束 `" >=1.17.0"` -> `">=3.32.0"`(与 Dart 3.8 对齐)
* 完善单元测试(24 个用例全部通过)

## 0.0.5

* 移除crypto依赖

## 0.0.4

* String增加query方法

## 0.0.3+1

* intl升级至0.20

## 0.0.3

* 适配flutter 3.32

## 0.0.2

* 方法名调整

## 0.0.1

* 第一个版本