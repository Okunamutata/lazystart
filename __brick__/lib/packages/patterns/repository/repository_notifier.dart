import 'dart:async';

import 'package:{{name.snakeCase()}}/packages/state_management/state_notifier.dart';

export 'package:{{name.snakeCase()}}/packages/state_management/state_notifier.dart';

/// Base class for repositories that manage a single piece of async state.
///
/// Extend this class and implement [fetch] to define how the data is loaded.
/// Override [expectedErrorList] to declare domain errors that should not be
/// reported to crash monitoring (e.g. "no results", "unauthenticated").
///
/// ```dart
/// class UserRepository extends RepositoryNotifier<UserModel> {
///   UserRepository({required UserApi api}) : _api = api;
///
///   final UserApi _api;
///
///   @override
///   FutureOr<UserModel> Function() get fetch => _api.getUser;
///
///   @override
///   Set<Type> get expectedErrorList => {UnauthenticatedException};
/// }
/// ```
///
/// {@category Business Logic}
/// {@category Core Repositories}
abstract class RepositoryNotifier<T> extends StateNotifier<T> {
  RepositoryNotifier({super.initial});

  FutureOr<T> Function() get fetch;

  Set<Type> get expectedErrorList => <Type>{};

  Result<T> get absoluteState => super.state;

  Future<void> fetchState({Duration? delay}) async {
    state = Loading<T>();
    try {
      if (delay != null) await Future<void>.delayed(delay);
      final T value = await fetch.call();
      state = Success<T>(value: value);
    } catch (e, s) {
      if (_isExpectedError(e)) {
        state = ExpectedFailure<T>(error: e);
        return;
      }
      state = Failure<T>(error: e);
      onUnexpectedError(e, s);
    }
  }

  /// Called when [fetchState] catches an error not in [expectedErrorList].
  ///
  /// Override to report to your crash-monitoring service (Sentry, Firebase, etc.).
  void onUnexpectedError(Object error, StackTrace stackTrace) {}

  bool _isExpectedError(Object? error) {
    if (error == null) return false;
    return expectedErrorList.contains(error.runtimeType);
  }

  bool hasUnexpectedError() {
    final Result<T> currentState = absoluteState;
    return currentState is Failure<T> && currentState is! ExpectedFailure<T>;
  }
}
