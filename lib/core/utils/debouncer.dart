import 'dart:async';

class Debouncer {
  final Duration duration;

  Timer? _timer;

  Debouncer({
    required this.duration,
  });

  void run(void Function() action) {
    cancel();

    _timer = Timer(
      duration,
      action,
    );
  }

  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  void dispose() {
    cancel();
  }
}