import '../models/user_model.dart';

/// Remote Data Source for Authentication.
///
/// Simulates API calls with a delay.
abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<UserModel> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    if (email == 'test@test.com' && password == '12345678') {
      return const UserModel(
        id: '1',
        email: 'test@test.com',
        name: 'Test User',
      );
    } else {
      throw 'Invalid credential';
    }
  }
}
