import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  final List<UserModel> _users = [
    UserModel(
      id: "admin_001",
      username: "admin",
      password: "admin123",
      role: "admin",
      nik: "0000000000000000",
    ),
  ];

  UserModel? _currentUser;

  // Getter untuk data user saat ini
  UserModel? get currentUser => _currentUser;

  // --- TAMBAHAN: Getter 'role' untuk memperbaiki error di LoginScreen ---
  String get role => _currentUser?.role ?? "";

  bool login(String username, String password) {
    try {
      final user = _users.firstWhere(
        (u) => u.username == username && u.password == password,
      );
      _currentUser = user;
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  bool register(String username, String password, String nik) {
    bool exists = _users.any((u) => u.username == username);
    if (exists) return false;

    String newId = DateTime.now().millisecondsSinceEpoch.toString();
    _users.add(
      UserModel(
        id: newId,
        username: username,
        password: password,
        role: "user",
        nik: nik,
      ),
    );
    notifyListeners();
    return true;
  }

  bool changePassword(String oldPassword, String newPassword) {
    if (_currentUser == null) return false;
    if (_currentUser!.password == oldPassword) {
      final index = _users.indexWhere((u) => u.id == _currentUser!.id);
      if (index != -1) {
        _users[index] = _users[index].copyWith(password: newPassword);
        _currentUser = _users[index];
        notifyListeners();
        return true;
      }
    }
    return false;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
