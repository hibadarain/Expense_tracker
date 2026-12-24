import 'package:expense_tracker/view/screens/auth/login_screen.dart';
import 'package:expense_tracker/view/screens/auth/sign_up.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';

import 'firebase_options.dart';

Future<void> main() async {
  await GetStorage.init();


    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );


  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_ , child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
            theme: ThemeData(
              textTheme: GoogleFonts.plusJakartaSansTextTheme(),

              colorScheme: .fromSeed(seedColor: Colors.deepPurple),
            ),

          home: const LoginScreen(),
        );
      },
    );
    // return MaterialApp(
    //   title: 'Flutter Demo',
    //   theme: ThemeData(
    //     textTheme: GoogleFonts.plusJakartaSansTextTheme(),
    //
    //     colorScheme: .fromSeed(seedColor: Colors.deepPurple),
    //   ),
    //   home: const LoginScreen(),

  }
}


