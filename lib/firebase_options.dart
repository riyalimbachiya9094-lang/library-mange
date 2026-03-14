import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;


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
        return macos;
      case TargetPlatform.windows:
        return windows;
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
    apiKey: 'AIzaSyAyPxT5BaBogyHAdvVEvRTghJf5lOZtA1Y',
    appId: '1:533478076088:web:71098bfbc2d83d33500e4d',
    messagingSenderId: '533478076088',
    projectId: 'library-management-app-a7311',
    authDomain: 'library-management-app-a7311.firebaseapp.com',
    storageBucket: 'library-management-app-a7311.firebasestorage.app',
    measurementId: 'G-3NLHHQLBHJ',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBVW6gwwOpiBZQyxW-rUHUXa2wztD71cVo',
    appId: '1:533478076088:android:0bbf8f79196cbd29500e4d',
    messagingSenderId: '533478076088',
    projectId: 'library-management-app-a7311',
    storageBucket: 'library-management-app-a7311.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDaS85rGxbqAbMEQiBcBsUNnokEWFcz0KI',
    appId: '1:533478076088:ios:c8c02cc9e05f6029500e4d',
    messagingSenderId: '533478076088',
    projectId: 'library-management-app-a7311',
    storageBucket: 'library-management-app-a7311.firebasestorage.app',
    iosBundleId: 'com.example.libraryManagementApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDaS85rGxbqAbMEQiBcBsUNnokEWFcz0KI',
    appId: '1:533478076088:ios:c8c02cc9e05f6029500e4d',
    messagingSenderId: '533478076088',
    projectId: 'library-management-app-a7311',
    storageBucket: 'library-management-app-a7311.firebasestorage.app',
    iosBundleId: 'com.example.libraryManagementApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAyPxT5BaBogyHAdvVEvRTghJf5lOZtA1Y',
    appId: '1:533478076088:web:6b17a5f8d9870861500e4d',
    messagingSenderId: '533478076088',
    projectId: 'library-management-app-a7311',
    authDomain: 'library-management-app-a7311.firebaseapp.com',
    storageBucket: 'library-management-app-a7311.firebasestorage.app',
    measurementId: 'G-TWKXZGRV2F',
  );
}
