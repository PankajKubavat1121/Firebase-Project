import 'package:firebase_project/core/services/firestore_service.dart';
import 'package:firebase_project/repositories/user_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final fireStoreServiceProvider = Provider((ref) => FireStoreService());

final userRepositoryProvider = Provider((ref) => UserRepository(ref.read(fireStoreServiceProvider)));
