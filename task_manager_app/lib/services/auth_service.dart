import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';

class AuthService {
  Future<ParseUser?> signUp(String email, String password) async {
    final user = ParseUser(email, password, email);

    var response = await user.signUp();
    if (response.success) {
      return user;
    } else {
      throw Exception(response.error!.message);
    }
  }

  Future<ParseUser?> login(String email, String password) async {
    final user = ParseUser(email, password, null);

    var response = await user.login();
    if (response.success) {
      return user;
    } else {
      throw Exception(response.error!.message);
    }
  }

  Future<void> logout() async {
    final user = await ParseUser.currentUser() as ParseUser?;
    await user?.logout();
  }

  Future<ParseUser?> getCurrentUser() async {
    return await ParseUser.currentUser() as ParseUser?;
  }
}