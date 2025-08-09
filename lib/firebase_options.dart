import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDtaoEMeZEsu8JyT0qo2yglD9vAjKofAEA',
    appId: '1:897178692627:web:27d9f9dd5d7ac2796f23e6',
    messagingSenderId: '897178692627',
    projectId: 'sempiterno-test',
    authDomain: 'sempiterno-test.firebaseapp.com',
    storageBucket: 'sempiterno-test.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDtaoEMeZEsu8JyT0qo2yglD9vAjKofAEA',
    appId: '1:897178692627:android:27d9f9dd5d7ac2796f23e6',
    messagingSenderId: '897178692627',
    projectId: 'sempiterno-test',
    storageBucket: 'sempiterno-test.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyARMOHy2sThUMwBRoxxwkqpMRULSq8R3gE',
    appId: '1:897178692627:ios:7ea577f6e2382ae46f23e6',
    messagingSenderId: '897178692627',
    projectId: 'sempiterno-test',
    storageBucket: 'sempiterno-test.firebasestorage.app',
    iosClientId: '897178692627-abcdefghijklmnop.apps.googleusercontent.com',
    iosBundleId: 'com.example.sempiternoTest',
  );
}
