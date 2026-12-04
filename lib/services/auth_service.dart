import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  Future<bool> get hasAccount async => (await SharedPreferences.getInstance()).getString('accountEmail') != null;

  String _hash(String salt, String password) => sha256.convert(utf8.encode('$salt::$password')).toString();

  String _newSalt() {
    final random = Random.secure();
    return List<int>.generate(24, (_) => random.nextInt(256)).map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();
  }

  Future<String?> createAccount({required String name, required String studentId, required String email, required String password}) async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString('accountEmail') != null) return 'An account already exists on this device. Please log in.';
    final normalizedEmail = email.trim().toLowerCase();
    final salt = _newSalt();
    await prefs.setString('accountName', name.trim());
    await prefs.setString('accountStudentId', studentId.trim());
    await prefs.setString('accountEmail', normalizedEmail);
    await prefs.setString('accountPasswordSalt', salt);
    await prefs.setString('accountPasswordHash', _hash(salt, password));
    return null;
  }

  Future<String?> signIn({required String identity, required String password}) async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString('accountEmail');
    final salt = prefs.getString('accountPasswordSalt');
    final savedHash = prefs.getString('accountPasswordHash');
    if (email == null || salt == null || savedHash == null) return 'No account found on this device. Create an account first.';
    final typedIdentity = identity.trim().toLowerCase();
    final savedStudentId = (prefs.getString('accountStudentId') ?? '').toLowerCase();
    if (typedIdentity != email && typedIdentity != savedStudentId) return 'Email or student ID not recognized.';
    if (_hash(salt, password) != savedHash) return 'That password does not match this account.';
    return null;
  }

  Future<Map<String, String>> accountProfile() async {
    final prefs = await SharedPreferences.getInstance();
    return {'name': prefs.getString('accountName') ?? 'Student', 'studentId': prefs.getString('accountStudentId') ?? ''};
  }

  Future<void> updateProfile({required String name, required String studentId}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('accountName', name.trim());
    await prefs.setString('accountStudentId', studentId.trim());
  }
}
