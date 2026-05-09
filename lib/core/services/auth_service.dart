import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  //  Single global instance
  static final AuthService _instance = AuthService._internal();

  //  Factory constructor returns same instance always
  factory AuthService() {
    return _instance;
  }

  //  Private internal constructor
  AuthService._internal() : _auth = FirebaseAuth.instance;

  final FirebaseAuth _auth;

  // Register
  Future<User> register(String email, String password) async {
    final result = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = result.user!;

    await user.updateDisplayName(email.split('@')[0]);
    await user.reload();

    return _auth.currentUser!;
  }

  // Email Login
  Future<User> login(String email, String password) async {
    final result = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = result.user!;

    // 🔥 If display name not set, set from email
    if (user.displayName == null || user.displayName!.isEmpty) {
      await user.updateDisplayName(email.split('@')[0]);
      await user.reload(); // refresh user data
    }

    return _auth.currentUser!;
  }

  // Phone Login
  Future<User> loginWithCredential(AuthCredential credential) async {
    final result = await _auth.signInWithCredential(credential);
    return result.user!;
  }

  // Logout
  Future<void> logout() async {
    await _auth.signOut();
  }

  // Current user
  User? get currentUser => _auth.currentUser;

  // Auth state stream
  Stream<User?> get authStateChanges => _auth.authStateChanges();
}
