import 'dart:async';

import 'package:flutter/foundation.dart';

/// An abstract class that provides simple, reactive state management.
///
/// [StateNotifier] uses the [Result] class to encapsulate different states.
/// When the state changes, it notifies all listeners.
///
/// **Example: Implementing a state-notifier**
/// ```dart
/// class MyNotifier extends StateNotifier<int> {
///   MyNotifier() : super(initial: const Initial<int>());
///
///   Future<void> fetch() async {
///     if (isLoading) return;
///     state = const Loading<int>();
///     try {
///       final int v = datasource.get();
///       state = Success<int>(value: v);
///     } catch (e) {
///       state = Failure<int>(error: e);
///     }
///   }
/// }
/// ```
///
/// **Example: Using an automatic listenable-builder**
///
/// ```dart
/// class MyStatelessWidget extends StatelessWidget {
///   const MyStatelessWidget({super.key, required this.notifier});
///
///   final StateNotifier<int> notifier;
///
///   @override
///   Widget build(BuildContext context) {
///     return ListenableBuilder(
///       listenable: notifier,
///       builder: (BuildContext context, _) {
///         return switch (notifier.state) {
///           Initial<int>() => const Text('initial'),
///           Loading<int>() => const Text('loading'),
///           Success<int>(value: int v) => Text('success: $v'),
///           Failure<int>(error: Object? e) => Text('error: $e'),
///         };
///       },
///     );
///   }
/// }
/// ```
///
/// **Example: Using a manual stateful-listener with side-effects**
///
/// **Important:** Always remove listeners in [dispose] to avoid memory leaks.
/// ```dart
/// class _MyWidgetState extends State<MyWidget> {
///   void _listener() => setState(() {});
///
///   @override
///   void initState() {
///     super.initState();
///     widget.notifier.addListener(_listener);
///   }
///
///   @override
///   void dispose() {
///     widget.notifier.removeListener(_listener);
///     super.dispose();
///   }
/// }
/// ```
///
/// {@category Business Logic}
abstract class StateNotifier<T> extends ChangeNotifier {
  StateNotifier({Result<T>? initial}) : _state = initial ?? Initial<T>();

  Result<T> _state;
  Completer<T> _completer = Completer<T>();

  Result<T> get state => _state;

  /// A future that resolves when the current operation reaches a terminal state.
  ///
  /// Completes with the [Success] value, or with the [Failure] error.
  /// Reset whenever the state transitions back to [Initial] or [Loading].
  Future<T> get futureValue => _completer.future;

  set state(Result<T> value) {
    if (_state == value) return;
    _state = value;
    switch (value) {
      case Initial<T>() || Loading<T>():
        if (_completer.isCompleted) _completer = Completer<T>();
      case Success<T>(value: T v):
        if (!_completer.isCompleted) _completer.complete(v);
      case Failure<T>(error: Object? e):
        if (!_completer.isCompleted) {
          _completer.completeError(e ?? StateError('Failure'));
          _completer.future.ignore();
        }
    }
    notifyListeners();
  }

  @override
  void dispose() {
    if (!_completer.isCompleted) {
      _completer.completeError(StateError('StateNotifier disposed before reaching a terminal state'));
      _completer.future.ignore();
    }
    super.dispose();
  }

  bool get isInitial => (_state is Initial<T>);
  bool get isLoading => (_state is Loading<T>);
  bool get isSuccess => (_state is Success<T>);
  bool get isFailure => (_state is Failure<T>);
  bool get isExpectedFailure => (_state is ExpectedFailure<T>);
}

/// A sealed class representing the result of an operation.
///
/// {@category Business Logic}
sealed class Result<T> {
  final T? value;
  const Result({this.value});
}

/// {@category Business Logic}
final class Initial<T> extends Result<T> {
  const Initial();
}

/// {@category Business Logic}
final class Loading<T> extends Result<T> {
  const Loading();
}

/// {@category Business Logic}
final class Success<T> extends Result<T> {
  @override
  T get value => super.value!;
  const Success({required super.value});
}

/// {@category Business Logic}
final class Failure<T> extends Result<T> {
  final Object? error;
  const Failure({this.error});
}

/// A [Failure] that represents an anticipated domain error — not reported to crash monitoring.
///
/// {@category Business Logic}
final class ExpectedFailure<T> extends Failure<T> {
  const ExpectedFailure({super.error});
}

/// Extension on [StateNotifier] providing a convenient subscription API.
extension StateNotifierHandler<T> on StateNotifier<T> {
  StateSubscription<T> subscribe(void Function(Result<T> event) handler) {
    return StateSubscription<T>._(this, handler);
  }
}

/// A subscription object for managing a [StateNotifier]'s state change listener.
///
/// Call [cancel] to remove the listener and prevent memory leaks.
final class StateSubscription<T> {
  StateSubscription._(this._notifier, this._handler) {
    _notifier.addListener(_listener);
  }

  final StateNotifier<T> _notifier;
  final void Function(Result<T>) _handler;

  void _listener() => _handler(_notifier.state);

  void cancel() {
    _notifier.removeListener(_listener);
  }
}
