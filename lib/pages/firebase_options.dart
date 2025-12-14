import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

class DefaultFirebaseOptions { // Kelas untuk mengelola konfigurasi Firebase
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    // Menambahkan konfigurasi untuk platform Android
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError('Konfigurasi iOS belum ditambahkan.');
      case TargetPlatform.macOS:
        throw UnsupportedError('Konfigurasi macOS belum ditambahkan.');
      case TargetPlatform.windows:
        throw UnsupportedError('Konfigurasi Windows belum ditambahkan.');
      default:
        throw UnsupportedError(
          'Platform tidak dikenal. Tidak ada konfigurasi Firebase.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey:
        "AIzaSyCV8RPbk1bqWW4v6mg4skMZsv6PP52mxo4", // Ganti dengan API Key Android
    appId:
        "1:532912094954:android:2f5b8c7e9f1d4a3c1b0a5", // Ganti dengan App ID Android
    messagingSenderId: "532912094954", // Sama dengan Web
    projectId: "myprojectfirebase-a4a36", // Sama dengan Web
    storageBucket:
        "myprojectfirebase-a4a36.firebasestorage.app", // Sama dengan Web
  );

  // Konfigurasi untuk platform Web
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyCV8RPbk1bqWW4v6mg4skMZsv6PP52mxo4",
    authDomain: "myprojectfirebase-a4a36.firebaseapp.com",
    projectId: "myprojectfirebase-a4a36",
    storageBucket: "myprojectfirebase-a4a36.firebasestorage.app",
    messagingSenderId: "532912094954",
    appId: "1:532912094954:web:68e702f1e91ba428bfa193",
    measurementId: "G-8LBD6P2Y5B",
  );
}
