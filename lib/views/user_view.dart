
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/user_firestore/user_view_model.dart';

class UserView extends ConsumerWidget {
  const UserView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(userViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: Text("User View")),
      body:
          (state.isLoading)
              ? Center(child: const CircularProgressIndicator())
              : ListView.builder(
                itemCount: state.users.length,
                itemBuilder: (_, index) {
                  final user = state.users[index];
                  return ListTile(title: Text(user.name), subtitle: Text(user.email));
                },
              ),
    );
  }
}
