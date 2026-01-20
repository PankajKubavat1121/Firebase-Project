import 'package:firebase_project/viewmodels/user_realtime_db/user_realtime_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddUserRealtimeView extends ConsumerWidget {
  AddUserRealtimeView({super.key});

  final nameController = TextEditingController();
  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(userRealtimeViewModelProvider);

    ref.listen(userRealtimeViewModelProvider, (previous, next) {
      if (previous?.isLoading == true && next.isLoading == false && next.error == null) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("User Added Successfully")));
      }

      if (next.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(next.error!)));
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text("Add User")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: "Name")),
            const SizedBox(height: 12),
            TextField(controller: emailController, decoration: const InputDecoration(labelText: "Email")),
            const SizedBox(height: 24),

            state.isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                  onPressed: () {
                    ref.read(userRealtimeViewModelProvider.notifier).addUser(email: emailController.text.trim(), name: nameController.text.trim());
                  },
                  child: const Text("Add User"),
                ),
          ],
        ),
      ),
    );
  }
}
