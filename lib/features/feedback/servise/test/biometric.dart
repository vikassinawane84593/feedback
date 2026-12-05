
import 'package:flutter/material.dart';
import 'package:userfeedback/features/feedback/servise/biometricservise.dart';

class BiometricTest extends StatelessWidget {
  BiometricTest({super.key});

  final BiometricService biometricService = BiometricService();

  Future<void> checkBiometric(BuildContext context) async {
    final result = await biometricService.authenticate();

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result
              ? 'Authentication Successful!'
              : 'Authentication Failed!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Biometric Test')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => checkBiometric(context),
          child: const Text('Authenticate'),
        ),
      ),
    );
  }
}
