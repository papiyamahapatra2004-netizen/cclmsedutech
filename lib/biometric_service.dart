import 'dart:io';
import 'package:local_auth/local_auth.dart';

class BiometricService {
  final LocalAuthentication _auth = LocalAuthentication();

  Future<bool> isBiometricAvailable() async {
    return await _auth.canCheckBiometrics || await _auth.isDeviceSupported();
  }

  Future<bool> authenticate() async {
    return await _auth.authenticate(
      localizedReason: 'Authenticate using fingerprint',
      options: AuthenticationOptions(
        biometricOnly: !Platform.isWindows,
        stickyAuth: true,
      ),
    );
  }
}
