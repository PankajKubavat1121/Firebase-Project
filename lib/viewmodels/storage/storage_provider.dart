import 'package:firebase_project/core/services/firebase_storage_service.dart';
import 'package:firebase_project/repositories/storage_repository.dart';
import 'package:firebase_project/viewmodels/storage/storage_state.dart';
import 'package:firebase_project/viewmodels/storage/storage_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final storageServiceProvider = Provider((ref) => FirebaseStorageService());

final storageRepositoryProvider = Provider((ref) => StorageRepository(ref.read(storageServiceProvider)));

final storageViewModelProvider = StateNotifierProvider<StorageViewModel, StorageState>((ref) {
  return StorageViewModel(ref.read(storageRepositoryProvider));
});
