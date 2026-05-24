/// Implements a service locator pattern.
///
/// It supports both eager and lazy singleton registration.
final class Locator {
  Locator._();

  static final Locator _instance = Locator._();

  static Locator get instance => _instance;

  final Set<Type> _disposable = <Type>{};
  final Map<Type, Object Function()> _factories = <Type, Object Function()>{};
  final Map<Type, Object> _singletons = <Type, Object>{};

  bool isDisposable<T>() => _disposable.contains(T);

  bool isReady<T>() => _singletons.containsKey(T);

  bool isRegistered<T>() => _singletons.containsKey(T) || _factories.containsKey(T);

  T call<T extends Object>() => get<T>();

  T get<T extends Object>() {
    if (!isRegistered<T>()) throw ArgumentError('$T not registered');
    if (!isReady<T>()) _singletons[T] = _factories[T]!.call();
    return _singletons[T] as T;
  }

  void registerLazySingleton<T extends Object>(T Function() factory, {bool disposable = false}) {
    if (isRegistered<T>()) throw ArgumentError('$T already registered');
    if (disposable) _disposable.add(T);
    _factories[T] = factory;
  }

  void registerSingleton<T extends Object>(T instance, {bool disposable = false}) {
    if (isRegistered<T>()) throw ArgumentError('$T already registered');
    if (disposable) _disposable.add(T);
    _singletons[T] = instance;
  }

  void unregister(Type type) {
    _factories.remove(type);
    _singletons.remove(type);
  }

  void disposeAllDisposables() {
    final Set<Type> toRemove = <Type>{};
    for (final Type type in _disposable) {
      unregister(type);
      toRemove.add(type);
    }
    _disposable.removeAll(toRemove);
  }

  void disposeSpecific(Type type) {
    if (_disposable.contains(type)) {
      unregister(type);
      _disposable.remove(type);
    }
  }

  void reset() {
    _factories.clear();
    _singletons.clear();
    _disposable.clear();
  }
}
