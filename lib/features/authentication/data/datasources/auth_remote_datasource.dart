import 'package:elcenter/features/authentication/domain/repos/auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Firebase Auth (email + password). Throws [FirebaseAuthException].
class AuthRemoteDatasource {
  AuthRemoteDatasource({required this.auth});

  final FirebaseAuth auth;

  Future<NewAccount> signUpNewUser(String email, String password) async {
    final cred = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = _required(cred.user);
    await user.sendEmailVerification();
    await auth.signOut(); // no session until the email is verified
    return (uid: user.uid, needsVerification: !user.emailVerified);
  }

  Future<String> signInWithEmail(String email, String password) async {
    final cred = await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = _required(cred.user);
    await user.reload(); // the cached emailVerified flag can be stale
    if (!user.emailVerified) {
      await _resendQuietly(user);
      await auth.signOut();
      throw FirebaseAuthException(code: 'email-not-verified');
    }
    await user.getIdToken(true); // token must carry email_verified = true
    return user.uid;
  }

  Future<void> signOut() => auth.signOut();

  User _required(User? user) {
    if (user == null) throw FirebaseAuthException(code: 'user-not-found');
    return user;
  }

  /// Lets a user whose first email got lost receive a new one.
  Future<void> _resendQuietly(User user) async {
    try {
      await user.sendEmailVerification();
    } on FirebaseAuthException {
      // Rate limited: the "not verified" error matters more.
    }
  }
}
