import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ramadan_2025/firebase_options.dart';
import 'package:ramadan_2025/pages/0.bottom_nav/bottom_nav.dart';
import 'package:ramadan_2025/pages/0.location_select_screen/db_handeler.dart';
import 'package:ramadan_2025/pages/0.location_select_screen/location_select_screen.dart';
import 'package:ramadan_2025/pages/0.splash_screen/view/splash_screen_view.dart';
import 'package:ramadan_2025/pages/1.first_home_screen/first_home_screen_view.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  bool hasSelectedDivision = await DbHandler().hasData();
 // WidgetsFlutterBinding.ensureInitialized();  // Ensure binding is initialized

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp(hasSelectedDivision: hasSelectedDivision));
  //runApp(const MyApp());
}

class MyApp extends StatelessWidget {

final bool hasSelectedDivision;
const MyApp({required this.hasSelectedDivision});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'সাওম-صوم',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            // Set the default font to a Google Font
            textTheme: GoogleFonts.notoSansMiaoTextTheme(Theme.of(context).textTheme),
            //colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
           home: hasSelectedDivision
          ?  SplashScreenView(num: 2,) // If data exists, skip selection
          : SplashScreenView(num: 1,), // Show selection screen
        );
      },
    );
  }
}
