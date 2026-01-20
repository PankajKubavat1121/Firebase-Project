import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../viewmodels/phone_auth/phone_auth_view_model.dart';
import 'otp_view.dart';

class PhoneLoginView extends ConsumerWidget {
  PhoneLoginView({super.key});

  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(phoneAuthViewModelProvider, (prev, next) {
      if (next.successMessage == "OTP sent") {
        Navigator.push(context, MaterialPageRoute(builder: (_) => OtpView()));
      }

      if (next.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(next.error!)));
      }
    });

    final state = ref.watch(phoneAuthViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Phone Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: phoneController, decoration: const InputDecoration(labelText: "Phone Number", hintText: "+91XXXXXXXXXX")),
            const SizedBox(height: 20),
            state.isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                  onPressed: () {
                    ref.read(phoneAuthViewModelProvider.notifier).sendOtp(phoneController.text.trim());
                  },
                  child: const Text("Send OTP"),
                ),
          ],
        ),
      ),
    );
  }
}
