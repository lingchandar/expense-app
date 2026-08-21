import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import '../constants/app_constants.dart';

class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  final _secureStorage = const FlutterSecureStorage();
  final _localAuth = LocalAuthentication();

  Future<bool> get hasPinSet async =>
      (await _secureStorage.read(key: AppConstants.secureKeyPin)) != null;

  Future<void> setPin(String pin) async {
    final hash = _hash(pin);
    await _secureStorage.write(key: AppConstants.secureKeyPin, value: hash);
  }

  Future<bool> verifyPin(String pin) async {
    final stored = await _secureStorage.read(key: AppConstants.secureKeyPin);
    if (stored == null) return false;
    return stored == _hash(pin);
  }

  Future<bool> get biometricAvailable async {
    final canCheck = await _localAuth.canCheckBiometrics;
    final isSupported = await _localAuth.isDeviceSupported();
    return canCheck && isSupported;
  }

  Future<bool> authenticateWithBiometrics() async {
    try {
      return await _localAuth.authenticate(
        localizedReason: 'Unlock Tandem Expense Manager',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );
    } catch (_) {
      return false;
    }
  }

  Future<void> setBiometricEnabled(bool enabled) async {
    await _secureStorage.write(
      key: AppConstants.secureKeyBiometricEnabled,
      value: enabled.toString(),
    );
  }

  Future<bool> get biometricEnabled async =>
      (await _secureStorage.read(
              key: AppConstants.secureKeyBiometricEnabled)) ==
      'true';

  Future<bool> loginWithEmailPassword({
    required String email,
    required String password,
    bool isSignUp = false,
  }) async {
    try {
      final userToken = _hash('email:$email::$password');
      await _secureStorage.write(key: 'auth_email', value: email);
      await _secureStorage.write(key: 'auth_token', value: userToken);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<String?> get currentEmail async =>
      await _secureStorage.read(key: 'auth_email');

  String _hash(String input) {
    final bytes = utf8.encode('tandem_salt::$input');
    return sha256.convert(bytes).toString();
  }
}
