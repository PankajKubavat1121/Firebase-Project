

import 'package:firebase_project/core/services/firebase_anonymous_auth_service.dart';
import 'package:firebase_project/repositories/anonymous_auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final firebaseAnonymousAuthServiceProvider = Provider((ref) => FirebaseAnonymousAuthService());

final anonymousAuthRepositoryProvider = Provider((ref) => AnonymousAuthRepository(ref.read(firebaseAnonymousAuthServiceProvider)));