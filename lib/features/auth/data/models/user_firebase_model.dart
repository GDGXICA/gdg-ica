import 'package:gdg_ica/features/auth/domain/entities/user_entity.dart';
import 'package:google_sign_in/google_sign_in.dart';

class UserFirebaseModel extends UserEntity {
  final GoogleSignInAccount user;
  final String accessToken;
  final String idToken;

  UserFirebaseModel({
    required this.user,
    required this.accessToken,
    required this.idToken,
  }) : super(
          name: user.displayName ?? '',
          email: user.email,
          photoUrl: user.photoUrl,
          token: accessToken, // este será el que usarás con Gmail API
        );
}
