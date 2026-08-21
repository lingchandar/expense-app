import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/services/auth_service.dart';

class PinSetupScreen extends StatefulWidget {
  const PinSetupScreen({super.key});

  @override
  State<PinSetupScreen> createState() => _PinSetupScreenState();
}

class _PinSetupScreenState extends State<PinSetupScreen> {
  final _pinController = TextEditingController();
  final _confirmController = TextEditingController();
  int _step = 0;
  String? _error;

  Future<void> _submit() async {
    if (_pinController.text != _confirmController.text) {
      setState(() {
        _error = 'PINs do not match. Try again.';
        _step = 0;
        _pinController.clear();
        _confirmController.clear();
      });
      return;
    }

    await AuthService.instance.setPin(_pinController.text);
    if (!mounted) return;
    context.go('/dashboard');
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Set Up Security PIN')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Spacer(),
            Icon(Icons.security, size: 64, color: scheme.primary),
            const SizedBox(height: 24),
            Text(
              _step == 0 ? 'Create a 4-digit PIN' : 'Confirm your 4-digit PIN',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _step == 0 ? _pinController : _confirmController,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 4,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 28, letterSpacing: 12),
              decoration: const InputDecoration(counterText: ''),
              onChanged: (v) {
                if (v.length == 4) {
                  if (_step == 0) {
                    setState(() => _step = 1);
                  } else {
                    _submit();
                  }
                }
              },
            ),
            if (_error != null)
              Text(_error!, style: TextStyle(color: scheme.error)),
            const Spacer(),
            TextButton(
              onPressed: () => context.go('/dashboard'),
              child: const Text('Skip for now'),
            ),
          ],
        ),
      ),
    );
  }
}
