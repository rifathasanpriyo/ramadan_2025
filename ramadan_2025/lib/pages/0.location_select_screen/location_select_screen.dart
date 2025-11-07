import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:ramadan_2025/config/colors/colors.dart';
import 'package:ramadan_2025/config/text_style/text_style.dart';
import 'package:ramadan_2025/pages/0.bottom_nav/bottom_nav.dart';
import 'package:ramadan_2025/pages/0.location_select_screen/controller/location_controller.dart';
import 'package:ramadan_2025/pages/0.location_select_screen/db_handeler.dart';
import 'package:ramadan_2025/pages/1.first_home_screen/first_home_screen_view.dart';

class LocationSelectScreen extends StatefulWidget {
  const LocationSelectScreen({super.key});

  @override
  State<LocationSelectScreen> createState() => _LocationSelectScreenState();
}

class _LocationSelectScreenState extends State<LocationSelectScreen> {
  // List of divisions
  final List<String> divisions = [
    "Dhaka",
    "Chittagong",
    "Rajshahi",
    "Khulna",
    "Barisal",
    "Sylhet",
    "Rangpur"
  ];

  // Selected division
  String? selectedDivision;
  @override
  void initState() {
    super.initState();
    _requestPermissions();
  }

    Future<void> _requestPermissions() async {
    var status = await Permission.location.request();
    if (status.isGranted) {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      
    }
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assest/images/jikir_backgroud.png"),
              fit: BoxFit.cover)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Padding(
          padding: const EdgeInsets.only(top: 100),
          child: Column(
            children: [
              Center(
                child: BoldText(
                  text: "আপনার বিভাগ নির্বাচন করুন",
                  color: Colors.white,
                  fontSize: 22.sp,
                ),
              ),
              SizedBox(height: 20.h),
              Center(
                child: DropdownButton<String>(
                  hint: Text("Select your division",style: TextStyle( 
                    color: Colors.white
                  ),),
                  value: selectedDivision,
                  icon: Icon(Icons.arrow_drop_down),
                  isExpanded: false,
                  style: TextStyle(color: Colors.black, fontSize: 16.sp),
                  underline: Container(
                    height: 2,
                    color: Colors.grey,
                  ),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedDivision = newValue;
                    });
                  },
                  items: divisions.map<DropdownMenuItem<String>>((String division) {
                    return DropdownMenuItem<String>(
                      value: division,
                      child: Text(division),
                    );
                  }).toList(),
                ),
              ),
              SizedBox(height: 40.h),
              ElevatedButton(
                onPressed: ()async{
                  if (selectedDivision != null) {
                    // Save the selected division and proceed
                    await DbHandler().insertData( 8,selectedDivision!);
                    print("Selected Division: $selectedDivision");
      
        Get.offAll(HomePage());
                    
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Please select a division")),
                    );
                  }
                },
                child: Text("Proceed"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
