import 'package:{{name.snakeCase()}}/packages/http_client/exceptions/api_token_null_exception.dart';
import 'package:{{name.snakeCase()}}/packages/patterns/repository/repository_notifier.dart';

/// Placeholder user model — replace with your real domain model.
final class UserModel {
  const UserModel({required this.id, required this.email});
  final String id;
  final String email;
}

/// Holds the authenticated user's profile, shared across the app.
///
/// Access via [UserRepository.instance] after the service locator is initialised.
///
/// {@category Core Repositories}
class UserRepository extends RepositoryNotifier<UserModel> {
  UserRepository._() : super(initial: const Initial<UserModel>());

  static final UserRepository instance = UserRepository._();

  @override
  Set<Type> get expectedErrorList => <Type>{ApiTokenNullException};

  @override
  Future<UserModel> Function() get fetch => () async {
        // Replace with a real API call, e.g.: await _api.getUser();
        throw UnimplementedError('UserRepository.fetch is not implemented');
      };
}
