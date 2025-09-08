import 'package:gdg_ica/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:gdg_ica/features/auth/data/models/user_firebase_model.dart';
import 'package:gdg_ica/features/auth/data/repositories/auth_repository.dart';
import 'package:gdg_ica/features/auth/domain/entities/user_entity.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthFirebaseDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<UserEntity> signInWithGoogle() async {
    return await remoteDataSource.signInWithGoogle();
  }

  @override
  Future<void> signOut() {
    return remoteDataSource.signOut();
  }

  @override
    Future<UserFirebaseModel?> signInSilently() {
    return remoteDataSource.signInSilently();
  }

  @override
  Future<bool> isSignedIn() {
    return remoteDataSource.isUserSignedIn();
  }
}
