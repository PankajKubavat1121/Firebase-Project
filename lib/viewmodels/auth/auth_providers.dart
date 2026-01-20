import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/services/firebase_auth_service.dart';
import '../../repositories/auth_repository.dart';

final firebaseAuthServiceProvider = Provider((ref) => FirebaseAuthService());

final authRepositoryProvider = Provider((ref) => AuthRepository(ref.read(firebaseAuthServiceProvider)));