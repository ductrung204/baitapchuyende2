import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  // Đăng ký
  Future<User?> register(String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      print('Đăng ký thành công: ${result.user?.email}');
      return result.user;
    } on FirebaseAuthException catch (e) {
      print('LỖI CODE: ${e.code}');
      print('LỖI MESSAGE: ${e.message}');
      return null;
    } catch (e) {
      print('LỖI KHÁC: $e');
      return null;
    }
  }

  // Đăng nhập
  Future<User?> login(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      print('Đăng nhập thành công: ${result.user?.email}');
      return result.user;
    } on FirebaseAuthException catch (e) {
      print('LỖI CODE: ${e.code}');
      print('LỖI MESSAGE: ${e.message}');
      return null;
    } catch (e) {
      print('LỖI KHÁC: $e');
      return null;
    }
  }

  // Đăng xuất
  Future<void> logout() async {
    await _auth.signOut();
  }
}
