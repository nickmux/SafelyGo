import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:safely_go/pages/login_page.dart';

import 'pages/main_page.dart';

import 'package:firebase_core/firebase_core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: FirebaseOptions(
        apiKey: "AIzaSyCk-JpKWSbiixbIKUkUuQIW5boXdqynpo4",
        appId: "1:6735545479:android:280ab5aa3603d0468aa422",
        messagingSenderId: "6735545479",
        projectId: "safelygo-backend",
      ),
    );
  } catch (e) {
    print("e");
  }
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        cardTheme: CardThemeData(
          shape: Border(),
          elevation: 3,
        ), // add sharper edges to the cards
        navigationBarTheme: NavigationBarThemeData(),
        buttonTheme: ButtonThemeData(shape: LinearBorder()),

        // This is the theme of your application.
        //dark
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        useMaterial3: true,
        useSystemColors: true,
        iconTheme: IconThemeData(color: Color(0xFF4B5358)),
        colorScheme: ColorScheme(
          secondary: Color(0xFF104547),
          onSecondary: Color(0xFFC0FFD2),
          primary: Color.fromARGB(255, 148, 15, 66),
          primaryContainer: Color(0xFF104547),
          brightness: Brightness.light,
          error: Color.fromARGB(255, 148, 15, 66),
          onPrimary: Color(0xFF4B5358),
          onError: Color.fromARGB(255, 148, 15, 66),
          surface: Color(0xFFD2D6EF),
          onSurface: Color(0xFF4B5358),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),

        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
      ),
      home: const AuthGateway(),
    );
  }
}

class AuthGateway extends StatelessWidget {
  const AuthGateway({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: ((context, snapshot) {
        //Che
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasData && snapshot.data != null) {
          return const Hub();
        }
        
        return LoginPage();
      }),
    );
  }
}
