import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
        return desktop;
      default:
        return web;
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "AIzaSyBOd0UkwCiYsUNqJlb5VbGmLtqrJEJ81Qc",
    appId: "1:315873703533:android:0a9f6b709dc996db643164",
    messagingSenderId: "315873703533",
    projectId: "task5-da7f8",
    storageBucket: "task5-da7f8.firebasestorage.app",
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: "YOUR_IOS_API_KEY",
    appId: "YOUR_IOS_APP_ID",
    messagingSenderId: "YOUR_SENDER_ID",
    projectId: "YOUR_PROJECT_ID",
    storageBucket: "YOUR_STORAGE_BUCKET",
    iosClientId: "YOUR_IOS_CLIENT_ID",
    iosBundleId: "YOUR_IOS_BUNDLE_ID",
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyBChUoXiZBdpB8rQJYUTGGno5Eh6AtKj_E",
    appId: "1:315873703533:web:38211b9feacf2a83643164",
    messagingSenderId: "315873703533",
    projectId: "task5-da7f8",
    authDomain: "task5-da7f8.firebaseapp.com",
    storageBucket: "task5-da7f8.firebasestorage.app",
  );

  static const FirebaseOptions desktop = FirebaseOptions(
    apiKey: "AIzaSyBChUoXiZBdpB8rQJYUTGGno5Eh6AtKj_E",
    appId: "1:315873703533:web:38211b9feacf2a83643164",
    messagingSenderId: "315873703533",
    projectId: "task5-da7f8",
    storageBucket: "task5-da7f8.firebasestorage.app",
  );
}
