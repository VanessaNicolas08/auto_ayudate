import 'package:hive/hive.dart';
import '../models/user_model.dart';

class AuthService {
  static final Box<UserModel> _usersBox =
      Hive.box<UserModel>('users');

  static Future<void> registerUser(
    UserModel user,
  ) async {
    await _usersBox.put(
      user.email,
      user,
    );
  }

  static UserModel? login(
    String email,
    String password,
  ) {
    final user = _usersBox.get(email);

    if (user != null &&
        user.password == password) {
      return user;
    }

    return null;
  }

  static UserModel? getUser(
    String email,
  ) {
    return _usersBox.get(email);
  }
}