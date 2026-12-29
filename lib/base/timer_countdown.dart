import 'dart:async';

typedef DOnTimerCountdownCallback = void Function(int millisUntilFinished);

/// 倒计时
class DTimerCountdown {
  /// 定时器
  Timer? _mTimer;

  /// Timer是否启动.
  bool _isActive = false;

  /// 计时代次,使停止前未完成的尾部延时回调失效
  int _generation = 0;

  /// Timer间隔 单位毫秒，默认1000毫秒(1秒).
  int _interval;

  /// 倒计时总时间,单位毫秒
  int _totalTime;

  /// 定时器回调
  DOnTimerCountdownCallback? _onTimerCountdownCallback;

  /// 初始化
  ///
  /// [interval] 倒计时间隔,单位毫秒,<=0 时自动钳制为 1000ms
  /// [totalTime] 倒计时总时长,单位毫秒,<=0 时为 0(需后续通过 [setTotalTime] 设置)
  DTimerCountdown({
    int interval = Duration.millisecondsPerSecond,
    int totalTime = 0,
  })  : _interval = interval > 0 ? interval : Duration.millisecondsPerSecond,
        _totalTime = totalTime > 0 ? totalTime : 0;

  /// 设置Timer间隔
  ///
  /// [interval] 间隔,单位毫秒;<=0 时自动钳制为 1000ms,不抛异常
  void setDuration(int interval) {
    _interval = interval > 0 ? interval : Duration.millisecondsPerSecond;
  }

  /// 设置Timer间隔
  ///
  /// [interval] 间隔,单位秒;<=0 时自动钳制为 1 秒
  void setDurationFromSecond(int interval) {
    setDuration(interval * 1000);
  }

  /// 设置倒计时
  ///
  /// [totalTime] 总时间,单位毫秒;<=0 时忽略本次设置,保留原有值
  void setTotalTime(int totalTime) {
    if (totalTime <= 0) return;
    _totalTime = totalTime;
  }

  /// 设置倒计时
  ///
  /// [totalTime] 总时间,单位秒;<=0 时忽略本次设置
  void setTotalTimeWithSecond(int totalTime) {
    setTotalTime(totalTime * 1000);
  }

  /// 停止倒计时,保留剩余时间,可通过[startCountDown]继续
  void stop() {
    _generation++;
    _mTimer?.cancel();
    _mTimer = null;
    _isActive = false;
  }

  /// 启动倒计时Timer.
  void startCountDown() {
    if (_isActive || _interval <= 0 || _totalTime <= 0) return;
    _isActive = true;
    final generation = _generation;
    Duration duration = Duration(milliseconds: _interval);
    _doCallback(_totalTime);
    _mTimer = Timer.periodic(duration, (Timer timer) {
      int time = _totalTime - _interval;
      _totalTime = time;
      if (time >= _interval) {
        _doCallback(time);
      } else if (time == 0) {
        _doCallback(time);
        cancel();
      } else {
        timer.cancel();
        Future.delayed(Duration(milliseconds: time), () {
          if (generation != _generation) return;
          _totalTime = 0;
          _doCallback(0);
          cancel();
        });
      }
    });
  }

  void setOnTimerCountdownCallback(void Function(int) callback) {
    _onTimerCountdownCallback = callback;
  }

  void _doCallback(int time) {
    if (_onTimerCountdownCallback != null) {
      _onTimerCountdownCallback!(time);
    }
  }

  /// Timer是否启动.
  bool get isActive => _isActive;

  /// 取消计时器.
  void cancel() {
    _generation++;
    _mTimer?.cancel();
    _mTimer = null;
    _isActive = false;
  }
}