// // File: lib/firebase_options.dart

// import 'package:firebase_core/firebase_core.dart'
//     show FirebaseOptions, FirebasePlatform;
// import 'package:flutter/foundation.dart'
//     show defaultTargetPlatform, kIsWeb, TargetPlatform;

// class DefaultFirebaseOptions {
//   static FirebaseOptions get currentPlatform {
//     if (kIsWeb) {
//       return web;
//     }
//     switch (defaultTargetPlatform) {
//       case TargetPlatform.android:
//         throw UnsupportedError(
//           'Konfigurasi Android belum ditambahkan. Kirimkan data Android untuk saya buatkan.',
//         );
//       case TargetPlatform.iOS:
//         throw UnsupportedError(
//           'Konfigurasi iOS belum ditambahkan. Kirimkan data iOS untuk saya buatkan.',
//         );
//       case TargetPlatform.macOS:
//         throw UnsupportedError(
//           'Konfigurasi macOS belum ditambahkan.',
//         );
//       case TargetPlatform.windows:
//         throw UnsupportedError(
//           'Konfigurasi Windows belum ditambahkan.',
//         );
//       case TargetPlatform.linux:
//         throw UnsupportedError(
//           'Konfigurasi Linux belum ditambahkan.',
//         );
//       default:
//         throw UnsupportedError(
//           'Platform tidak dikenal. Tidak ada konfigurasi Firebase.',
//         );
//     }
//   }

//   /// 🔵 Konfigurasi Firebase Web
//   static const FirebaseOptions web = FirebaseOptions(
//     apiKey: "AIzaSyCV8RPbk1bqWW4v6mg4skMZsv6PP52mxo4",
//     authDomain: "myprojectfirebase-a4a36.firebaseapp.com",
//     projectId: "myprojectfirebase-a4a36",
//     storageBucket: "myprojectfirebase-a4a36.firebasestorage.app",
//     messagingSenderId: "532912094954",
//     appId: "1:532912094954:web:68e702f1e91ba428bfa193",
//     measurementId: "G-8LBD6P2Y5B",
//   );
// }
