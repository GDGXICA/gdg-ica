import 'package:gdg_ica/features/auth/data/models/user_firebase_model.dart';
import 'package:gdg_ica/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> signInWithGoogle();
  Future<void> signOut();
  Future<bool> isSignedIn();
   Future<UserFirebaseModel?> signInSilently();
}