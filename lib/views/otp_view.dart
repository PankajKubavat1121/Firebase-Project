import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../viewmodels/phone_auth/phone_auth_view_model.dart';

class OtpView extends ConsumerWidget {
  OtpView({super.key});

  final otpController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(phoneAuthViewModelProvider, (prev, next) {
      if (next.user != null) {
       // Navigator.pushReplacementNamed(context, '/home');
      }
    });

    final state = ref.watch(phoneAuthViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Verify OTP")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: otpController, decoration: const InputDecoration(labelText: "OTP")),
            const SizedBox(height: 20),
            state.isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                  onPressed: () {
                    ref.read(phoneAuthViewModelProvider.notifier).verifyOtp(otpController.text.trim());
                  },
                  child: const Text("Verify"),
                ),
          ],
        ),
      ),
    );
  }
}
