import 'package:cafe/feature/models/app_user.dart';
import 'package:cafe/feature/repo/auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthRepo implements AuthRepo{
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  @override
  Future<AppUser?> loginWithEmailPassword(String email, String password) async {
    try{
      UserCredential userCredential = await firebaseAuth.signInWithEmailAndPassword(email: email, password: password);
      AppUser user = AppUser(uid: userCredential.user!.uid, email: email);
      return user;
    }catch (e){
      throw Exception('login failed: $e');
    }
  }
  @override
  Future<AppUser?> registerwithEmailPassword(String name, String email, String password) async {
    try{
      UserCredential userCredential = await firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
      AppUser user = AppUser(uid: userCredential.user!.uid, email: email);
      return user;
    }catch (e){
      throw Exception('login failed: $e');
    }
  }
  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();
  }
  @override
  Future<void> deleteAccount() async{
    try{
      final user = firebaseAuth.currentUser;

      if(user == null) throw Exception('no user logged in');

      await user.delete();

      await logout();
    }catch (e){
      throw Exception('failded:$e');
    }

  }

  @override
  Future<AppUser?> getCurrentUser() async{
    final firebaseUser = firebaseAuth.currentUser;

    if(firebaseUser == null) return null;

    return AppUser(uid: firebaseUser.uid, email: firebaseUser.email!);
  }

  @override
  Future<String> sendPasswordResetEmail(String email) async{
   try{ await firebaseAuth.sendPasswordResetEmail(email: email);
    return "pass rest eamil check your inbox"; }catch (e){
     return "An error";
   }
  }

  @override
  Future<AppUser?> signInWithGoogle() async {
    try {
      final googleUser = await GoogleSignIn().signIn();

      // If user cancelled Google Sign In
      if (googleUser == null) return null;

      final googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
      await FirebaseAuth.instance.signInWithCredential(credential);

      final user = userCredential.user;

      if (user == null) return null;

      // Convert Firebase user → AppUser
      return AppUser(
        uid: user.uid,
        email: user.email ?? "",
      );
    } catch (e) {
      print("Google Sign In Error: $e");
      return null;
    }
  }

}