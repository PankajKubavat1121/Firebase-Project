import 'package:firebase_project/core/services/realtime_db_service.dart';
import 'package:firebase_project/repositories/user_realtime_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userRealtimeServicesProvider = Provider((ref) => RealtimeDbServices());

final userRealtimeRepositoryProvider = Provider((ref) => UserRealtimeRepository(ref.read(userRealtimeServicesProvider)));
