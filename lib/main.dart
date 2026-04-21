import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDnsGs6xqsrhmdmQ2TlA2iAWCBB8o1t8sc",
      authDomain: "barberapp-9d298.firebaseapp.com",
      projectId: "barberapp-9d298",
      storageBucket: "barberapp-9d298.firebasestorage.app",
      messagingSenderId: "674809197627",
      appId: "1:674809197627:web:4a0e18690f5eb60ad2801e",
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Đặt lịch cắt tóc',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
