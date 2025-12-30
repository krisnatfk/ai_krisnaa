import 'package:ai_krisna/screen/ai_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() async {
  // 1. Pastikan binding flutter sudah siap untuk operasi async sebelum runApp
  WidgetsFlutterBinding.ensureInitialized();
  
  // 2. Load env DULUAN sebelum menjalankan aplikasi
  await dotenv.load(fileName: ".env");

  // 3. Baru jalankan aplikasi
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        title: "AI Krisna",
        debugShowCheckedModeBanner: false,
        home: AiScreen(),
      ),
    );
  }
}