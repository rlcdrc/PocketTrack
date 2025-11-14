import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBGeLTEqRoLdfsGu9bE4vkFzKt-7qF9ZHw",
            authDomain: "pockettrack-9be23.firebaseapp.com",
            projectId: "pockettrack-9be23",
            storageBucket: "pockettrack-9be23.firebasestorage.app",
            messagingSenderId: "737142955647",
            appId: "1:737142955647:web:2bbf80d0ab81b8ea4fa94a"));
  } else {
    await Firebase.initializeApp();
  }
}
