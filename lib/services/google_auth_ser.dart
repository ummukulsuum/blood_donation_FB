// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class GoogleAuthService {
//   static Future<UserCredential?> signInWithGoogle() async {
//     try {
//       final GoogleSignInAccount? googleUser =
//           await GoogleSignIn().signIn();

//       if (googleUser == null) return null;

//       final GoogleSignInAuthentication googleAuth =
//           await googleUser.authentication;

//       final credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );

//       UserCredential userCredential =
//           await FirebaseAuth.instance.signInWithCredential(credential);

//       final user = userCredential.user;

//       if (user != null) {
//         final userDoc = FirebaseFirestore.instance
//             .collection('users')
//             .doc(user.uid);

//         final snapshot = await userDoc.get();

//         if (!snapshot.exists) {
//           await userDoc.set({
//             'uid': user.uid,
//             'name': user.displayName,
//             'email': user.email,
//             'photo': user.photoURL,
//             'createdAt': Timestamp.now(),
//           });
//         }
//       }

//       return userCredential;
//     } catch (e) {
//       print('Google Sign-In Error: $e');
//       return null;
//     }
//   }
// }
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<UserCredential?> signInWithGoogle() async {
    try {
      // Optional: sign out to force account picker
      await _googleSignIn.signOut();

      // Step 1: Google account selection
      final GoogleSignInAccount? googleUser =
          await _googleSignIn.signIn();

      if (googleUser == null) {
        return null; // User cancelled
      }

      // Step 2: Get auth details
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // Step 3: Create Firebase credential
      final AuthCredential credential =
          GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Step 4: Sign in to Firebase
      return await _auth.signInWithCredential(credential);

    } catch (e) {
      rethrow; // send error back to UI
    }
  }
}
