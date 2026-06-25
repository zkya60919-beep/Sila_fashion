import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get android => const FirebaseOptions(
    apiKey: 'AIzaSyDlI-yDZknIcJnza1L4ziM8KzjybH4nebg',
    appId: '1:95239747322:android:7534f083d11b58ee973b43',
    messagingSenderId: '95239747322',
    projectId: 'sila-3df8e',
    storageBucket: 'sila-3df8e.firebasestorage.app',
  );

  static FirebaseOptions get current => android;
}
