import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:ramadan_2025/pages/0.bottom_nav/bottom_nav.dart';
import 'package:ramadan_2025/pages/9.quarn/quarn_sikhun.dart';
import 'package:ramadan_2025/pages/9.quarn/quarn_view.dart';

class QuranMainView extends StatefulWidget {
  const QuranMainView({super.key});

  @override
  State<QuranMainView> createState() => _QuranMainViewState();
}

class _QuranMainViewState extends State<QuranMainView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assest/images/jikir_backgroud.png"),
              fit: BoxFit.cover)),
      child: Scaffold( 
        backgroundColor: Colors.transparent,
         appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text("আল-কুরআন",style: const TextStyle( 
            color: Colors.white
          ),),
          //   leading: IconButton(
          //   icon: Icon(Icons.arrow_back,color: Colors.white,),
          //   onPressed: () => Get.to(HomePage()),
          // ),
          automaticallyImplyLeading: false,
          
        ),
        body: Padding(
          padding: const EdgeInsets.only(left: 8,right: 8,bottom: 10,top: 30,),
          child: Column(
            children: [
GestureDetector(
  onTap: () {
    Get.to(VideoScreen());
  },
  child: Container(
    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 14),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.blue.shade500, Colors.blue.shade800], 
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(16), 
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.25),
          blurRadius: 10,
          offset: Offset(4, 4),
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "কুরআন শিখুন",
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 20,
            color: Colors.white,
            fontFamily: 'NotoSansBengali',
            shadows: [
              Shadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 4,
                offset: Offset(2, 2),
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.2), 
          ),
          padding: EdgeInsets.all(8),
          child: Icon(
            Icons.arrow_forward_rounded,
            color: Colors.white,
            size: 32,
          ),
        ),
      ],
    ),
  ),
),

              GestureDetector(
                onTap: () {
                  Get.to(QuarnView(quanUrl: "https://drive.google.com/uc?export=download&id=1cuBcWnxHk9ZxKfTz78siTJEQIZ_4_iL5", appTitle: "আল-কুরআন (পার্ট ১)"));
                },
                child: Card(
                  child: ListTile( 
                    title: Text(" আল-কুরআন (পার্ট ১)"),
                    trailing: Icon(Icons.arrow_forward),
                  ),
                ),
              ),
               GestureDetector(
                onTap: () {
                   Get.to(QuarnView(quanUrl: "https://drive.google.com/uc?export=download&id=1i5m07MqJ1IGaXt_AoVWyinq90rug8WoP", appTitle: "আল-কুরআন (পার্ট ২)"));
                },
                 child: Card(
                  child: ListTile( 
                    title: Text(" আল-কুরআন (পার্ট ২)"),
                    trailing: Icon(Icons.arrow_forward),
                  ),
                               ),
               ),
               GestureDetector(
                onTap: () {
                  Get.to(QuarnView(quanUrl: "https://drive.google.com/uc?export=download&id=1-64lttcJotEEzDqN0_0frVfrv05P_dib", appTitle: "আল-কুরআন (পার্ট ৩)"));
                },
                 child: Card(
                  child: ListTile( 
                    title: Text(" আল-কুরআন (পার্ট ৩)"),
                    trailing: Icon(Icons.arrow_forward),
                  ),
                               ),
               ),
               GestureDetector(
                onTap: () {
                  Get.to(QuarnView(quanUrl: "https://drive.google.com/uc?export=download&id=1WndmTfbAKOJ7aSbvCjZxeOLcyP48Ll8p", appTitle: "আল-কুরআন (পার্ট ৪)"));
                },
                 child: Card(
                  child: ListTile( 
                    title: Text(" আল-কুরআন (পার্ট ৪)"),
                    trailing: Icon(Icons.arrow_forward),
                  ),
                               ),
               ),
               GestureDetector(
                onTap: () {
                  Get.to(QuarnView(quanUrl: "https://drive.google.com/uc?export=download&id=1pUm_AOESKlIYJsc0U8qsLfQmFXNpwmx8", appTitle: "আল-কুরআন (পার্ট ৫)"));
                },
                 child: Card(
                  child: ListTile( 
                    title: Text(" আল-কুরআন (পার্ট ৫)"),
                    trailing: Icon(Icons.arrow_forward),
                  ),
                               ),
               ),
            ],
          ),
        ) ,
      ),
    );
  }
}