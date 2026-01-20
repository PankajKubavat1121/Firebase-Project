import 'dart:io';

import 'package:firebase_project/viewmodels/storage/storage_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class UploadView extends ConsumerWidget {
  const UploadView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(storageViewModelProvider);
    ref.listen(storageViewModelProvider, (previous, next) {
      if (next.imageUrl != null) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Upload successful")));
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text("Upload Image")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (state.isLoading) CircularProgressIndicator(),
          Center(
            child: ElevatedButton(
              onPressed: () async {
                final picker = ImagePicker();
                final image = await picker.pickImage(source: ImageSource.gallery);
                if (image != null) {
                  ref.read(storageViewModelProvider.notifier).uploadProfileImage(file: File(image.path), uid: "user123");
                }
              },
              child: const Text("Upload Image"),
            ),
          ),
        ],
      ),
    );
  }
}
