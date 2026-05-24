/// Compile-time environment variables injected via `--dart-define` or
/// `--dart-define-from-file`.
///
/// Pass values at build time:
/// ```
/// flutter run --dart-define-from-file=.env/dev.json
/// flutter build ios --dart-define-from-file=.env/prod.json
/// ```
///
/// Required keys: `API_URL`, `APP_NAME`, `ENVIRONMENT`
const String API_URL = String.fromEnvironment('API_URL');
const String APP_NAME = String.fromEnvironment('APP_NAME', defaultValue: '{{name.pascalCase()}}');
const String ENVIRONMENT = String.fromEnvironment('ENVIRONMENT', defaultValue: 'dev');
const bool IS_TEST = bool.fromEnvironment('IS_TEST', defaultValue: false);
