import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBfkmJ6qiSwgEqxBLYZ3NyPzED36h7ujo4",
            authDomain: "rep-x-5afy5y.firebaseapp.com",
            projectId: "rep-x-5afy5y",
            storageBucket: "rep-x-5afy5y.firebasestorage.app",
            messagingSenderId: "79244044904",
            appId: "1:79244044904:web:232c53bf835c9d7121a9dd"));
  } else {
    await Firebase.initializeApp();
  }
}
