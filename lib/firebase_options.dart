import 'package:firebase_core/firebase_core.dart';


const String kFirebaseApiKey = 'PASTE_YOUR_WEB_API_KEY';
const String kFirebaseAuthDomain = 'pharma-sales-60f42.firebaseapp.com';
const String kFirebaseProjectId = 'pharma-sales-60f42';
const String kFirebaseStorageBucket = 'pharma-sales-60f42.firebasestorage.app';
const String kFirebaseMessagingSenderId = '803944874540';
const String kFirebaseAppId = '1:803944874540:web:3a2740fe0c37e8c1080789';

const List<String> kAdminEmails = ['selenasameh31@gmail.com'];

bool get kFirebaseConfigured => !kFirebaseApiKey.startsWith('PASTE');

FirebaseOptions get firebaseWebOptions => const FirebaseOptions(
      apiKey: kFirebaseApiKey,
      authDomain: kFirebaseAuthDomain,
      projectId: kFirebaseProjectId,
      storageBucket: kFirebaseStorageBucket,
      messagingSenderId: kFirebaseMessagingSenderId,
      appId: kFirebaseAppId,
    );
