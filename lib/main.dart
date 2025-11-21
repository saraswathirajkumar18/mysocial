import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'package:mysocial/firebase/push_service.dart';
import 'package:mysocial/view_models/login_view_model.dart';
import 'package:mysocial/views/splash_screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

// await Firebase.initializeApp(
//   options: DefaultFirebaseOptions.currentPlatform,
// );
//   FirebaseMessaging.onBackgroundMessage(PushService.backgroundHandler);
//   await PushService.init();
 runApp(
  MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => LoginViewModel()),
  ],
  child: MyApp(),
  ),
);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Social',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.robotoTextTheme(),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home:SplashScreen(),
    );
  }
}

