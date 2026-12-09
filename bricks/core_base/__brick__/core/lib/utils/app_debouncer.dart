part of '../core.dart';

/// Cancels any pending callback before scheduling a new delayed action.
///
/// Used for search inputs and rapid form field changes in Cubits and Stateful
/// widgets. Call [dispose] (or [cancel]) when the owner is closed.
final class AppDebouncer {
  AppDebouncer({this.duration = const Duration(milliseconds: 350)});

  final Duration duration;
  Timer? _timer;

  bool get isActive => _timer?.isActive ?? false;

  void run(void Function() action, {Duration? duration}) {
    _timer?.cancel();
    _timer = Timer(duration ?? this.duration, action);
  }

  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  void dispose() => cancel();
}
