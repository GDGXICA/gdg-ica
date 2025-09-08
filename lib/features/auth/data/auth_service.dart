import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthResult {
  final GoogleSignInAccount user;
  final String accessToken;
  final String idToken;

  AuthResult({
    required this.user,
    required this.accessToken,
    required this.idToken,
  });
}

class AuthService {
  static const String webClientId =
      '258291389182-momt9crhgf871fqnlda1q3p0nmd181hr.apps.googleusercontent.com';

  static const List<String> scopes = [
    'email',
    'profile',
    'https://www.googleapis.com/auth/gmail.readonly',
  ];



  Future<AuthResult> signInWithGoogle() async {
    await GoogleSignIn.instance.initialize(serverClientId: webClientId);

    final account = await GoogleSignIn.instance.authenticate(scopeHint: scopes);
    final authz = await account.authorizationClient.authorizeScopes(scopes);

    final idToken = account.authentication.idToken;
    final accessToken = authz.accessToken;

    final credential = GoogleAuthProvider.credential(
      idToken: idToken,
      accessToken: accessToken,
    );

    await FirebaseAuth.instance.signInWithCredential(credential);

    return AuthResult(
      user: account,
      accessToken: accessToken,
      idToken: idToken ?? '',
    );
  }

  Future<void> signOut() async {
    await GoogleSignIn.instance.signOut();
    await FirebaseAuth.instance.signOut();
  }
}
