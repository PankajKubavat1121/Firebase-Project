import 'package:firebase_project/views/login_view.dart';
import 'package:firebase_project/views/register_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../viewmodels/anonymous/anonymous_view_model.dart';

class AnonymousLoginView extends ConsumerWidget {
  const AnonymousLoginView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(anonymousAuthViewModelProvider, (previous, next) {
      if (next.user != null) {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => RegisterView()));
      }
      if (next.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(next.error!)));
      }
    });
    final state = ref.watch(anonymousAuthViewModelProvider);
    return Scaffold(
      appBar: AppBar(title: const Text("Welcome"), centerTitle: true),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.person_outline, size: 80, color: Colors.grey),
              const SizedBox(height: 20),
              const Text("Continue without login", style: TextStyle(fontSize: 18)),
              const SizedBox(height: 30),
              state.isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                    onPressed: () {
                      ref.read(anonymousAuthViewModelProvider.notifier).loginAsGuest();
                    },
                    child: const Text("Continue as Guest"),
                  ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => LoginView()));
                },
                child: const Text("Login with Account"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
