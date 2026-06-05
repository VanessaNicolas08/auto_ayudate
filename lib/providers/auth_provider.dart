import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? currentUser;

  bool get isLoggedIn => currentUser != null;

  Future<void> loadSession() async {
    final box = await Hive.openBox('session');

    final email = box.get('email');

    if (email != null) {
      final usersBox = await Hive.openBox<UserModel>('users');

      for (var user in usersBox.values) {
        if (user.email == email) {
          currentUser = user;
          break;
        }
      }
    }

    notifyListeners();
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final usersBox = await Hive.openBox<UserModel>('users');

    final exists = usersBox.values.any(
      (user) => user.email == email,
    );

    if (exists) return false;

    final user = UserModel(
      name: name,
      email: email,
      password: password,
    );

    await usersBox.add(user);

    currentUser = user;

    final sessionBox = await Hive.openBox('session');
    await sessionBox.put('email', email);

    notifyListeners();

    return true;
  }

  Future<bool> login(
    String email,
    String password,
  ) async {
    final usersBox = await Hive.openBox<UserModel>('users');

    try {
      final user = usersBox.values.firstWhere(
        (u) =>
            u.email == email &&
            u.password == password,
      );

      currentUser = user;

      final sessionBox =
          await Hive.openBox('session');

      await sessionBox.put(
        'email',
        email,
      );

      notifyListeners();

      return true;
    } catch (_) {
      return false;
    }
  }

  List<UserModel> get allUsers {
    final usersBox = Hive.box<UserModel>('users');
    return usersBox.values.toList();
  }

  Future<bool> updateCurrentUser({
    String? name,
    String? email,
    String? password,
  }) async {
    if (currentUser == null) return false;

    final usersBox = await Hive.openBox<UserModel>('users');

    if (email != null && email != currentUser!.email) {
      final exists = usersBox.values.any((user) => user.email == email);
      if (exists) return false;
    }

    currentUser!
      ..name = name ?? currentUser!.name
      ..email = email ?? currentUser!.email
      ..password = password?.isNotEmpty == true ? password! : currentUser!.password;

    await currentUser!.save();

    final sessionBox = await Hive.openBox('session');
    await sessionBox.put('email', currentUser!.email);

    notifyListeners();
    return true;
  }

  Future<void> deleteCurrentUser() async {
    if (currentUser == null) return;

    await currentUser!.delete();
    currentUser = null;

    final sessionBox = await Hive.openBox('session');
    await sessionBox.clear();

    notifyListeners();
  }

  Future<void> switchUser(UserModel user) async {
    currentUser = user;
    final sessionBox = await Hive.openBox('session');
    await sessionBox.put('email', user.email);
    notifyListeners();
  }

  Future<void> logout() async {
    currentUser = null;

    final sessionBox =
        await Hive.openBox('session');

    await sessionBox.clear();

    notifyListeners();
  }
}