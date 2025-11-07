import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:ramadan_2025/config/colors/colors.dart';
import 'package:ramadan_2025/config/text_style/text_style.dart';
import 'package:ramadan_2025/main.dart';
import 'package:ramadan_2025/pages/0.location_select_screen/controller/location_controller.dart';
import 'package:ramadan_2025/pages/0.location_select_screen/db_handeler.dart';
import 'package:ramadan_2025/pages/10.chat_bot/chat_bot.dart';
import 'package:ramadan_2025/pages/11.mosjid_find/mosjid_find_view.dart';
import 'package:ramadan_2025/pages/12.choto_sura/view/choto_sura_view.dart';
import 'package:ramadan_2025/pages/2.namaz_time/Prayer_Time_Data_controller.dart';
import 'package:ramadan_2025/pages/3.ramadan_time/view/ramadan_time_view.dart';
import 'package:ramadan_2025/pages/4.allah_name/view/allah_name_view.dart';
import 'package:ramadan_2025/pages/5.jikir/view/jikir_view.dart';
import 'package:ramadan_2025/pages/6.dua/view/dua_view.dart';
import 'package:ramadan_2025/pages/7.kihbla/kibhla_view.dart';
import 'package:ramadan_2025/pages/8.zakat_calculator/zakat_view.dart';
import 'package:ramadan_2025/pages/9.quarn/quarn_view.dart';
import 'package:ramadan_2025/pages/9.quarn/quran_main_view.dart';

class FirstHomeScreenView extends StatefulWidget {
  const FirstHomeScreenView({super.key});

  @override
  State<FirstHomeScreenView> createState() => _FirstHomeScreenViewState();
}

class _FirstHomeScreenViewState extends State<FirstHomeScreenView> {
  final LocationController locationController = Get.put(LocationController());
  String convertTo12HourFormat(String time24Hour, BuildContext context) {
    List<String> parts = time24Hour.split(":");
    int hour = int.parse(parts[0]);
    int minute = int.parse(parts[1]);
    TimeOfDay time = TimeOfDay(hour: hour, minute: minute);
    return time.format(context); // Pass the context here
  }

  final List<String> divisions = [
    "Dhaka",
    "Chittagong",
    "Rajshahi",
    "Khulna",
    "Barisal",
    "Sylhet",
    "Rangpur"
  ];
  String? selectedDivision;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color.fromARGB(255, 189, 231, 200),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              customAppBar(),
              SizedBox(
                height: 10,
              ),
              Center(child: allCatagoryBotton()),
              //SizedBox(height: 12,),
              Padding(
                padding: const EdgeInsets.all(6.0),
                child:     Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 400.h,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  //color: primaryColor,
                                  image: DecorationImage(
                                      image: AssetImage(
                                          "assest/images/namaz_bg2.png"),
                                      fit: BoxFit.fill),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(20.r),
                                    topRight: Radius.circular(20.r),
                                    bottomLeft: Radius.circular(20.r),
                                    bottomRight: Radius.circular(20.r),
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 18,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                Colors.white.withOpacity(
                                                    0.2), // Transparent white for glass effect
                                                Colors.green.withOpacity(
                                                    0.3), // Light green for freshness
                                              ],
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                                16), // Rounded corners
                                            border: Border.all(
                                                color: Colors.white
                                                    .withOpacity(0.4),
                                                width: 1), // Subtle border
                                          ),
                                          child: ClipRRect(
                                              borderRadius: BorderRadius.circular(
                                                  16), // Ensure blur effect follows rounded corners
                                              child: BackdropFilter(
                                                filter: ImageFilter.blur(
                                                    sigmaX: 10,
                                                    sigmaY: 10), // Blur effect
                                                child: Padding(
                                                  padding: const EdgeInsets.only(left: 8),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.center,
                                                    children: [
                                                      BoldText(
                                                          text:
                                                              "আজকের নামাজের সময়: ",
                                                          color: Colors.white,
                                                          fontSize: 16.sp),
                                                      GetBuilder<
                                                              PrayerTimeController>(
                                                          init:
                                                              PrayerTimeController(),
                                                          builder: (controller) {
                                                            if (controller
                                                                    .isLoading &&
                                                                controller
                                                                        .isSelected ==
                                                                    false) {
                                                              // Show loading indicator
                                                              return Center(
                                                                  child: SizedBox(
                                                                height: 20,
                                                                width: 20,
                                                                child:
                                                                    CircularProgressIndicator(
                                                                  strokeWidth: 2,
                                                                ),
                                                              ));
                                                            }
                                                  
                                                            if (controller
                                                                .location
                                                                .isEmpty) {
                                                              // Handle no data scenario
                                                              return Center(
                                                                  child: Text(
                                                                      "No location found"));
                                                            }
                                                            return DropdownButton<
                                                                String>(
                                                              hint: Text(
                                                                controller
                                                                    .location,
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .white),
                                                              ),
                                                              value:
                                                                  selectedDivision,
                                                              icon: Icon(
                                                                Icons
                                                                    .arrow_drop_down,
                                                                color:
                                                                    Colors.white,
                                                              ),
                                                              dropdownColor:
                                                                  Colors
                                                                      .green[700],
                                                              isExpanded: false,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .white,
                                                                  fontSize:
                                                                      16.sp),
                                                              underline:
                                                                  Container(),
                                                              onChanged: (String?
                                                                  newValue) {
                                                                setState(() {
                                                                  selectedDivision =
                                                                      newValue;
                                                                  controller
                                                                          .isLoading =
                                                                      true;
                                                                  controller
                                                                          .isSelected =
                                                                      true;
                                                                  controller.fetchTimings(
                                                                      selectetedDivision:
                                                                          selectedDivision);
                                                                });
                                                              },
                                                              items: divisions.map<
                                                                  DropdownMenuItem<
                                                                      String>>((String
                                                                  division) {
                                                                return DropdownMenuItem<
                                                                    String>(
                                                                  value: division,
                                                                  child: Text(
                                                                      division),
                                                                );
                                                              }).toList(),
                                                            );
                                                          }),
                                                    ],
                                                  ),
                                                ),
                                              ))),
                                    ),


                                     GetBuilder<PrayerTimeController>(
                  init: PrayerTimeController(),
                  builder: (controller) {
                    if (controller.isLoading) {
                      return const Center(child: CircularProgressIndicator(color: Colors.white,));
                    } else if (controller.timings == null) {
                      return const Center(child: Text("No timings available"));
                    } else {
                      return
                                    Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            NamazTime(
                                                controller,
                                                "assest/images/sunset_icon.png",
                                                "ফজর",
                                                controller.timings!.fajr,
                                                controller.timings!.sunrise),
                                            NamazTime(
                                                controller,
                                                "assest/images/fajor_icon.png",
                                                "সূর্যোদয়",
                                                controller.timings!.sunrise,
                                                controller.timings!.sunset),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            NamazTime(
                                                controller,
                                                "assest/images/johor_icon.png",
                                                "যোহর",
                                                controller.timings!.dhuhr,
                                                controller.timings!.asr),
                                            NamazTime(
                                                controller,
                                                "assest/images/asr_icon.png",
                                                "আসর",
                                                controller.timings!.asr,
                                                controller.timings!.maghrib),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            NamazTime(
                                                controller,
                                                "assest/images/magrib_icon.png",
                                                "মাগরিব",
                                                controller.timings!.maghrib,
                                                controller.timings!.isha),
                                            NamazTime(
                                                controller,
                                                "assest/images/isha_icon.png",
                                                "এশা",
                                                controller.timings!.isha,
                                                controller.timings!.fajr),
                                          ],
                                        ),
                                      ],
                                    );
                    }
                  }
                                     )
                                
                                  ],
                                ),
                              ),
                            ),
              ),
              // GetBuilder<PrayerTimeController>(
              //     init: PrayerTimeController(),
              //     builder: (controller) {
              //       if (controller.isLoading) {
              //         return const Center(child: CircularProgressIndicator());
              //       } else if (controller.timings == null) {
              //         return const Center(child: Text("No timings available"));
              //       } else {
              //         return Container(
              //           //padding: EdgeInsets.only(top: 20),
              //           decoration: BoxDecoration(
              //               // image: DecorationImage(image: AssetImage("assest/images/custom_appbar.png"),
              //               // fit: BoxFit.fill,

              //               // ),
              //               //borderRadius: BorderRadius.circular(20)
              //               ),
              //           child: Column(
              //             children: [
              //               BoldText(
              //                   text: "আজকের নামাজের সময়",
              //                   color: Colors.white,
              //                   fontSize: 18.sp),
              //               Row(
              //                 mainAxisAlignment: MainAxisAlignment.spaceAround,
              //                 children: [
              //                   NamazTime(
              //                       controller,
              //                       "assest/images/sunset_icon.png",
              //                       "ফজর",
              //                       controller.timings!.fajr,
              //                       controller.timings!.sunrise),
              //                   NamazTime(
              //                       controller,
              //                       "assest/images/fajor_icon.png",
              //                       "সূর্যোদয়",
              //                       controller.timings!.sunrise,
              //                       controller.timings!.sunset),
              //                 ],
              //               ),
              //               SizedBox(
              //                 height: 10,
              //               ),
              //               Row(
              //                 mainAxisAlignment: MainAxisAlignment.spaceAround,
              //                 children: [
              //                   NamazTime(
              //                       controller,
              //                       "assest/images/johor_icon.png",
              //                       "যোহর",
              //                       controller.timings!.dhuhr,
              //                       controller.timings!.asr),
              //                   NamazTime(
              //                       controller,
              //                       "assest/images/asr_icon.png",
              //                       "আসর",
              //                       controller.timings!.asr,
              //                       controller.timings!.maghrib),
              //                 ],
              //               ),
              //               SizedBox(
              //                 height: 10,
              //               ),
              //               Row(
              //                 mainAxisAlignment: MainAxisAlignment.spaceAround,
              //                 children: [
              //                   NamazTime(
              //                       controller,
              //                       "assest/images/magrib_icon.png",
              //                       "মাগরিব",
              //                       controller.timings!.maghrib,
              //                       controller.timings!.isha),
              //                   NamazTime(
              //                       controller,
              //                       "assest/images/isha_icon.png",
              //                       "এশা",
              //                       controller.timings!.isha,
              //                       controller.timings!.fajr),
              //                 ],
              //               ),





              //               //new
                       

              //               SizedBox(
              //                 height: 40,
              //               ),
              //             ],
              //           ),
              //         );
              //       }
              //     }),
            ],
          ),
        ),
      ),
    );
  }

  Padding NamazTime(
    PrayerTimeController controller,
    String iconPath,
    String NamazName,
    String StartTime,
    String EndTime,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Container(
        width: 110.w, // Smaller width
        padding: const EdgeInsets.symmetric(
            vertical: 8, horizontal: 4), // Reduced padding
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFB7E46C),
              Color(0xFF4CAF50)
            ], // Fresh green shades
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 0.5,
              blurRadius: 4,
              offset: Offset(1, 2),
            ),
          ],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            // Icon & Namaz Name
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  iconPath,
                  height: 20, // Smaller icon
                  width: 20,
                ),
                SizedBox(width: 4),
                BoldText(
                  text: NamazName,
                  color: Colors.white,
                  fontSize: 14, // Smaller font size
                ),
              ],
            ),

            // Divider
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3.0, horizontal: 8),
              child: Divider(
                thickness: 0.8,
                color: Colors.white.withOpacity(0.4),
              ),
            ),

            // Start and End Times
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    NormalText(text: "শুরু", color: Colors.white, fontSize: 10),
                    SizedBox(height: 2),
                    NormalText(
                      text: convertTo12HourFormat(StartTime, context),
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ],
                ),
                Text("|", style: TextStyle(color: Colors.white, fontSize: 16)),
                Column(
                  children: [
                    NormalText(text: "শেষ", color: Colors.white, fontSize: 10),
                    SizedBox(height: 2),
                    NormalText(
                      text: convertTo12HourFormat(EndTime, context),
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Container allCatagoryBotton() {
    return Container(
        padding: EdgeInsets.all(8),
        width: 330.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5), // Shadow color
              spreadRadius: 0, // Spread radius
              blurRadius: 3, // Blur radius
              offset: Offset(0, 0), // Changes position of shadow (x, y)
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
          child: GestureDetector(
            onTap: () => Get.to(RamadanTimeView()),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              //width: 270.w,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF00C6FF), Color(0xFF007BFF)],
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.calendar_month_sharp, color: Colors.white),
                  const SizedBox(width: 10),
                  BoldText(
                      text: "রমাদানের সময়সূচি",
                      color: Colors.white,
                      fontSize: 20.sp),
                  const SizedBox(width: 10),
                  const Icon(Icons.arrow_forward, color: Colors.white),
                ],
              ),
            ),
          ),
        ),
            SizedBox(
              height: 8.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () {
                   Get.to(JikirView());
                  },
                  child: Container(
                    //padding: EdgeInsets.only(left: 12,right: 12,top: 6,bottom: 6),
                    width: 70.w,
                    height: 60.h,
                    decoration: BoxDecoration(
                        color: Color(0xFFededec),
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assest/images/jikir_icon.png",
                          height: 30,
                          width: 30,
                        ),
                        SizedBox(
                          height: 6,
                        ),
                        NormalText(
                            text: "জিকির", color: fontColor, fontSize: 12.sp)
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(DuaView());
                  },
                  child: Container(
                    //padding: EdgeInsets.only(left: 12,right: 12,top: 6,bottom: 6),
                    width: 70.w,
                    height: 60.h,
                    decoration: BoxDecoration(
                        color: Color(0xFFededec),
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assest/images/dowa_icon.png",
                          height: 30,
                          width: 30,
                        ),
                        SizedBox(
                          height: 6,
                        ),
                        NormalText(
                            text: "দোয়া", color: fontColor, fontSize: 12.sp)
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(QuranMainView());
                    // Get.to(MosqueWebView());
                  },
                  child: Container(
                    // padding: EdgeInsets.only(left: 12,right: 12,top: 6,bottom: 6),
                    width: 70.w,
                    height: 60.h,
                    decoration: BoxDecoration(
                        color: Color(0xFFededec),
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assest/images/hadis_icon.png",
                          height: 30,
                          width: 30,
                        ),
                        SizedBox(
                          height: 6,
                        ),
                        NormalText(
                            text: "কুরআন", color: fontColor, fontSize: 12.sp)
                      ],
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 6,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () {
                //Get.to(QiblaCompass());
                   Get.to(IslamicChatBot());
                  },
                  child: Container(
                    //padding: EdgeInsets.only(left: 12,right: 12,top: 6,bottom: 6),
                    width: 70.w,
                    height: 60.h,
                    decoration: BoxDecoration(
                        color: Color(0xFFededec),
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assest/images/bot.png",
                          height: 30,
                          width: 30,
                        ),
                        SizedBox(
                          height: 6,
                        ),
                        NormalText(
                            text: "চ্যাট বট", color: fontColor, fontSize: 12.sp)
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(ZakatCalculator());
                  },
                  child: Container(
                    //padding: EdgeInsets.only(left: 12,right: 12,top: 6,bottom: 6),
                    width: 70.w,
                    height: 60.h,
                    decoration: BoxDecoration(
                        color: Color(0xFFededec),
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assest/images/jakat_icon.png",
                          height: 30,
                          width: 30,
                        ),
                        SizedBox(
                          height: 6,
                        ),
                        NormalText(
                            text: "জাকাত", color: fontColor, fontSize: 12.sp)
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(ChotoSuraView());
                  },
                  child: Container(
                    // padding: EdgeInsets.only(left: 12,right: 12,top: 6,bottom: 6),
                    width: 70.w,
                    height: 60.h,
                    decoration: BoxDecoration(
                        color: Color(0xFFededec),
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assest/images/allah-icon.png",
                          height: 34,
                          width: 34,
                        ),
                        SizedBox(
                          height: 6,
                        ),
                        NormalText(
                            text: "ছোট সূরা",
                            color: fontColor,
                            fontSize: 11.sp)
                      ],
                    ),
                  ),
                )
              ],
            ),
          ],
        ));
  }

  Container customAppBar() {
    return Container(
      //height: 300.h,
      width: double.infinity,
      decoration: BoxDecoration(
          //color: primaryColor,
          image: DecorationImage(
              image: AssetImage("assest/images/custom_appbar.png"),
              fit: BoxFit.cover),
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20.r),
              bottomRight: Radius.circular(20.r))),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      color: Colors.white,
                    ),
                    GetBuilder<LocationController>(builder: (controller) {
                      if (controller.isloading) {
                        // Show loading indicator
                        return Center(child: CircularProgressIndicator());
                      }

                      if (controller.location.isEmpty) {
                        // Handle no data scenario
                        return Center(child: Text("No location found"));
                      }
                      return NormalText(
                          text: controller.location,
                          color: Colors.white,
                          fontSize: 18.sp);
                    })
                  ],
                ),
                // Icon(
                //   Icons.notifications,
                //   color: Colors.white,
                //   size: 30,
                // )
              ],
            ),
            SizedBox(
              height: 20.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // NormalText(
                    //     text: "পরবর্তী নামাজ",
                    //     color: Colors.grey,
                    //     fontSize: 16.sp),
                    Row(
                      children: [
                        StreamBuilder<DateTime>(
                          stream: Stream.periodic(
                              Duration(seconds: 1), (_) => DateTime.now()),
                          builder: (context, snapshot) {
                            if (!snapshot.hasData) {
                              return CircularProgressIndicator();
                            }

                            // Format the time to show only hours and minutes
                            final time =
                                DateFormat('hh:mm a').format(snapshot.data!);
                            final date = DateFormat('EEEE,MMM d,yyyy')
                                .format(snapshot.data!);
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                BoldText(
                                    text: time,
                                    color: Colors.white,
                                    fontSize: 30.sp),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.date_range_outlined,
                                      color: Colors.white70,
                                    ),
                                    NormalText(
                                        text: date,
                                        color: Colors.white70,
                                        fontSize: 14.sp),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),

                        // Icon(
                        //   Icons.arrow_forward,
                        //   color: Colors.white,
                        // ),
                        // BoldText(
                        //     text: "৪:১০", color: Colors.white, fontSize: 20.sp),
                      ],
                    ),
                    // SizedBox(
                    //   height: 14,
                    // ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Builder(
                          builder: (context) {
                            // Get the current Hijri date
                            HijriCalendar today = HijriCalendar.now();

                            // Format the Hijri date
                            String hijriDate = '${today.hDay - 1} ${today.longMonthName} ${today.hYear}';


                            return Padding(
                              padding: const EdgeInsets.only(left: 24),
                              child: NormalText(
                                  text: hijriDate,
                                  color: Colors.white70,
                                  fontSize: 14.sp),
                            );
                          },
                        )

                        // Row(
                        //   children: [
                        //     Icon(
                        //       Icons.date_range_outlined,
                        //       color: Colors.grey,
                        //     ),
                        //     NormalText(
                        //         text: "Sunday,Jan 5,2025",
                        //         color: Colors.grey,
                        //         fontSize: 18.sp),
                        //   ],
                        // ),
                        // Lottie.asset("assest/images/islamic_loti.json",
                        // width: 130,
                        // height: 130
                        // ),
                      ],
                    )
                  ],
                ),
                Lottie.asset("assest/images/islamic_icon2.json",
                    width: 130, height: 130),
              ],
            )
          ],
        ),
      ),
    );
  }
}
