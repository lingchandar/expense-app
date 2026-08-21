import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/services/auth_service.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  final _pinController = TextEditingController();
  String? _error;

  @override
  void initState() {
    super.initState();
    _tryBiometricOnLoad();
  }

  Future<void> _tryBiometricOnLoad() async {
    if (await AuthService.instance.biometricEnabled) {
      final ok = await AuthService.instance.authenticateWithBiometrics();
      if (!mounted) return;
      if (ok && context.mounted) context.go('/dashboard');
    }
  }

  Future<void> _verifyPin() async {
    final ok = await AuthService.instance.verifyPin(_pinController.text);
    if (!mounted) return;
    if (ok) {
      if (context.mounted) context.go('/dashboard');
    } else {
      setState(() => _error = 'Incorrect PIN');
      _pinController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              Icon(Icons.lock_outline, size: 64, color: scheme.primary),
              const SizedBox(height: 24),
              Text('Enter PIN', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 20),
              TextField(
                controller: _pinController,
                obscureText: true,
                keyboardType: TextInputType.number,
                maxLength: 4,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 28, letterSpacing: 12),
                decoration: const InputDecoration(counterText: ''),
                onChanged: (v) {
                  if (v.length == 4) _verifyPin();
                },
              ),
              if (_error != null)
                Text(_error!, style: TextStyle(color: scheme.error)),
              const SizedBox(height: 12),
              TextButton.icon(
                onPressed: () async {
                  final ok =
                      await AuthService.instance.authenticateWithBiometrics();
                  if (!mounted) return;
                  if (ok && context.mounted) {
                    context.go('/dashboard');
                  }
                },
                icon: const Icon(Icons.fingerprint),
                label: const Text('Use biometrics instead'),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
