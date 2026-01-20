

import 'package:firebase_project/core/services/firebase_phone_auth_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../repositories/phone_auth_repository.dart';

final firebasePhoneAuthServiceProvider = Provider((ref) => FirebasePhoneAuthService());

final phoneAuthRepositoryProvider = Provider((ref) => PhoneAuthRepository(ref.read(firebasePhoneAuthServiceProvider)));