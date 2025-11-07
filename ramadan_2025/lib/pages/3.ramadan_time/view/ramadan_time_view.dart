import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ramadan_2025/config/colors/colors.dart';
import 'package:ramadan_2025/config/text_style/text_style.dart';
import 'package:ramadan_2025/pages/3.ramadan_time/controller/ramadan_time_controller.dart';

class RamadanTimeView extends StatefulWidget {
  const RamadanTimeView({super.key});

  @override
  State<RamadanTimeView> createState() => _RamadanTimeViewState();
}

class _RamadanTimeViewState extends State<RamadanTimeView> {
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
  int minusIf = 0;
  int minusSh = 0;
  bool isLoading = false; // Add loading state

  /// Helper function to add minutes to a time string
  String minusShari(String time, int minutesToAdd) {
    List<String> parts = time.split(':');
    int hours = int.parse(parts[0]);
    int minutes = int.parse(parts[1]);

    DateTime dateTime = DateTime(2025, 1, 1, hours, minutes);
    DateTime newTime = dateTime.subtract(Duration(minutes: minutesToAdd));

    return "${newTime.hour.toString().padLeft(2, '0')}:${newTime.minute.toString().padLeft(2, '0')}";
  }

  String minusIfter(String time, int minutesToAdd) {
    List<String> parts = time.split(':');
    int hours = int.parse(parts[0]);
    int minutes = int.parse(parts[1]);

    DateTime dateTime = DateTime(2025, 1, 1, hours, minutes);
    DateTime newTime = dateTime.subtract(Duration(minutes: minutesToAdd));

    return "${newTime.hour.toString().padLeft(2, '0')}:${newTime.minute.toString().padLeft(2, '0')}";
  }

  void _onDivisionChanged(String? newValue) async {
    setState(() {
      selectedDivision = newValue;
      isLoading = true; // Set loading to true
    });

    await Future.delayed(Duration(seconds: 1)); // Simulate a delay for loading

    setState(() {
      if (selectedDivision == "Chittagong") {
        minusSh = 2;
        minusIf = 8;
      } 
      else if( selectedDivision == "Rajshahi" ){ 
         minusSh = -5;
        minusIf = -8;

      }
      else if( selectedDivision == "Dhaka" ){ 
         minusSh = 0;
        minusIf = 0;

      }
      else if( selectedDivision == "Khulna" ){ 
         minusSh = -6;
         minusIf = -2;

      }
       else if( selectedDivision == "Barisal" ){ 
         minusSh = -2;
         minusIf = 2;
      }
       else if( selectedDivision == "Sylhet" ){ 
         minusSh = 9;
         minusIf = 4;
      }
        else if( selectedDivision == "Rangpur" ) { 
         minusSh = 1;
         minusIf = -8;
      }
      isLoading = false; // Set loading to false
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
       decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assest/images/ramadan_bg2.png"),
              fit: BoxFit.cover)),
      child: Scaffold(
         backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title:
              NormalText(text: "রমদানের সময় সূচি", color: Colors.white, fontSize: 20),
          iconTheme: IconThemeData(
            color: Colors.white,
          ),
        ),
        body: GetBuilder<RamadanTimeController>(
          init: RamadanTimeController(),
          builder: (controller) {
            if (controller.ramadan_time_model.isEmpty) {
              return Center(child: CircularProgressIndicator());
            }
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButton<String>(
                    hint: Text("Dhaka",style: TextStyle(color: Colors.white),),
                    value: selectedDivision,
                    icon: Icon(Icons.arrow_drop_down,color: Colors.white,),
                    isExpanded: true,
                    dropdownColor: Colors.green,
                    style: TextStyle(color: Colors.white, fontSize: 16.sp),
                    onChanged: _onDivisionChanged,
                    items: divisions
                        .map<DropdownMenuItem<String>>((String division) {
                      return DropdownMenuItem<String>(
                        value: division,
                        child: Text(division),
                      );
                    }).toList(),
                  ),
                ),
                if (isLoading) // Show loader if loading is true
                  Center(
                    child: CircularProgressIndicator(),
                  )
                else
                  Expanded(
                    child: ListView.builder(
                      itemCount: controller.ramadan_time_model.length,
                      itemBuilder: (context, index) {
                        final ramadan = controller.ramadan_time_model[index];
                        String updatedSehriTime = minusShari(ramadan.sh, minusSh);
                        String updatedIftarTime = minusIfter(ramadan.iftar, minusIf);
      
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    gradient: LinearGradient(
      colors: [Colors.white, Colors.blue.shade50],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(0.4),
        blurRadius: 10,
        spreadRadius: 1,
        offset: const Offset(0, 5),
      ),
    ],
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.calendar_today, color: Colors.blueAccent, size: 28),
              const SizedBox(width: 8),
              BoldText(
                text: "${ramadan.num} রমজান",
                color: fontColor,
                fontSize: 22.sp,
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blueAccent, Colors.lightBlueAccent],
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.3),
                  blurRadius: 6,
                  offset: const Offset(2, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                NormalText(
                  text: ramadan.date,
                  color: Colors.white,
                  fontSize: 14.sp,
                ),
                NormalText(
                  text: ramadan.bar,
                  color: Colors.white,
                  fontSize: 14.sp,
                ),
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: 12),
      Divider(
        color: Colors.grey.shade300,
        thickness: 1,
        endIndent: 4,
      ),
      const SizedBox(height: 10),
      Row(
        children: [
          const Icon(Icons.alarm, color: Colors.green, size: 22),
          const SizedBox(width: 6),
          NormalText(
            text: "সাহরীর শেষ সময়: $updatedSehriTime AM",
            color: Colors.black87,
            fontSize: 16.sp,
          ),
        ],
      ),
      const SizedBox(height: 8),
      Row(
        children: [
          const Icon(Icons.sunny, color: Colors.orangeAccent, size: 22),
          const SizedBox(width: 6),
          NormalText(
            text: "ইফতারের সময়: $updatedIftarTime PM",
            color: Colors.black87,
            fontSize: 16.sp,
          ),
        ],
      ),
    ],
  ),
),

                        );
                      },
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
