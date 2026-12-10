import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCInwFjLC50hrRSmM9E1_aTsvXJPAmImBI",
            authDomain: "soccerflow.firebaseapp.com",
            projectId: "soccerflow",
            storageBucket: "soccerflow.firebasestorage.app",
            messagingSenderId: "195979373239",
            appId: "1:195979373239:web:da7615906a57e3fb1a7b32",
            measurementId: "G-GVCM2D3Q36"));
  } else {
    await Firebase.initializeApp();
  }
}
