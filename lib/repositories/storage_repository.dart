import 'dart:io';

import 'package:firebase_project/core/services/firebase_storage_service.dart';

class StorageRepository {
  final FirebaseStorageService _service;

  StorageRepository(this._service);

  Future<String> uploadImage({required File file, required String uid}) {
    return _service.uploadFile(file: file, path: 'profile_images/$uid.jpg');
  }
}
