import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:lottie/lottie.dart';
import 'package:ramadan_2025/pages/0.location_select_screen/controller/location_controller.dart';
import 'package:ramadan_2025/pages/0.splash_screen/controller/splash_controller.dart';

class SplashScreenView extends StatefulWidget {
  final int num;
  //const SplashScreenView({super.key});
   SplashScreenView({required this.num});
  @override
  _SplashScreenViewState createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreenView> 
    with SingleTickerProviderStateMixin {  // Critical mixin
    
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      vsync: this,  // Now valid due to the mixin
      duration: const Duration(seconds: 3), // Adjust speed here
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SplashController splashController = Get.put(SplashController(widget.num));
    return Container(
     
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assest/images/jikir_backgroud.png"),
              fit: BoxFit.cover)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            Center(
              child: Lottie.asset(
                "assest/images/splash.json",
                width: 600,
                height: 600,
                controller: _controller,
              ),
            ),
            CircularProgressIndicator(),
            Column(
              children: [
                Text("powered by NUBCC",style: TextStyle(color: Colors.white),),
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                      'assest/images/NUBCC-LOGO.png', // Fixed typo: 'assest' → 'assets'
                      width: 50,
                      height: 50,
                    ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}