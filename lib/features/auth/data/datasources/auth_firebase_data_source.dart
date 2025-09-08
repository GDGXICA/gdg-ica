import 'package:firebase_auth/firebase_auth.dart';
import 'package:gdg_ica/core/config/app_config.dart';
import 'package:gdg_ica/features/auth/data/models/user_firebase_model.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthFirebaseDataSource {
  static final String? _webClientId = AppConfig.instance.webClientId;

  static const List<String> _scopes = [
    'email',
    'profile',
    'https://www.googleapis.com/auth/gmail.readonly',
  ];

  final _googleSignIn = GoogleSignIn.instance;

  Future<UserFirebaseModel> signInWithGoogle() async {
    await _googleSignIn.initialize(serverClientId: _webClientId);
  
    final account = await _googleSignIn.authenticate(
      scopeHint: _scopes,
    );
    final authz = await account.authorizationClient.authorizeScopes(_scopes);

    final idToken = account.authentication.idToken;
    final accessToken = authz.accessToken;

    final credential = GoogleAuthProvider.credential(
      idToken: idToken,
      accessToken: accessToken,
    );

    await FirebaseAuth.instance.signInWithCredential(credential);

    return UserFirebaseModel(
      user: account,
      accessToken: accessToken,
      idToken: idToken ?? '',
    );
  }




  /// 🔹 Login silencioso (si ya hay sesión iniciada)
  Future<UserFirebaseModel?> signInSilently() async {
    await _googleSignIn.initialize(serverClientId: _webClientId);

    final account = await _googleSignIn.attemptLightweightAuthentication();

    if (account == null) {
      return null; // No había sesión activa
    }

    final authz = await account.authorizationClient.authorizeScopes(_scopes);

    final idToken = account.authentication.idToken;
    final accessToken = authz.accessToken;

    if (idToken == null) {
      return null;
    }

   

    return UserFirebaseModel(
      user: account,
      accessToken: accessToken,
      idToken: idToken,
    );
  }




  Future<bool> isUserSignedIn() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return false; // No hay usuario autenticado
     

    try {
      final tokenResult = await user.getIdTokenResult(
        true,
      ); // true = fuerza verificación

      // Verifica si el token expiró
      return tokenResult.expirationTime!.isAfter(DateTime.now());
    } catch (_) {
      return false; // Falló obtener token, posiblemente sesión inválida
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await FirebaseAuth.instance.signOut();
  }
}
