
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  Future<UserCredential> signUpWithGoogle() async {
    await GoogleSignIn.instance.initialize(
      serverClientId:
      '538521397367-ae97nmde5dhr94a876ggpb5nakud9p9a.apps.googleusercontent.com',
    );

    final GoogleSignInAccount googleUser =
    await GoogleSignIn.instance.authenticate();

    final GoogleSignInAuthentication googleAuth =
        googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    // Creates a Firebase user on the first successful sign-up.
    return FirebaseAuth.instance.signInWithCredential(credential);
  }
}
