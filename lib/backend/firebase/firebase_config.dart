import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCVVv5b1-cz3fpcJsoB_mlghDruM0B6NTw",
            authDomain: "kinshop-rdc.firebaseapp.com",
            projectId: "kinshop-rdc",
            storageBucket: "kinshop-rdc.firebasestorage.app",
            messagingSenderId: "80668183733",
            appId: "1:80668183733:web:60d077b13c0616439502fc",
            measurementId: "G-SQBHNR5VVK"));
  } else {
    await Firebase.initializeApp();
  }
}
