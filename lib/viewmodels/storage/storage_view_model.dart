import 'dart:io';

import 'package:firebase_project/repositories/storage_repository.dart';
import 'package:firebase_project/viewmodels/storage/storage_state.dart';
import 'package:flutter_riverpod/legacy.dart';

class StorageViewModel extends StateNotifier<StorageState> {
  final StorageRepository _repository;

  StorageViewModel(this._repository) : super(StorageState());

  Future<void> uploadProfileImage({required File file, required String uid}) async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      final url = await _repository.uploadImage(file: file, uid: uid);

      state = state.copyWith(isLoading: false, imageUrl: url);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
