import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:ramadan_2025/pages/0.location_select_screen/db_handeler.dart';
import 'package:ramadan_2025/pages/2.namaz_time/Prayer_Time_Data_model.dart';
import 'dart:convert';

class PrayerTimeController extends GetxController {
  bool isLoading = true;
  Timings? timings; // Store only the timings
  String location = '';
  bool isSelected=false;
  @override
  void onInit() {
    super.onInit();
    fetchTimings();
  }

  Future<void> fetchTimings({
    String? selectetedDivision,
  }) async {
    isLoading = true;
    update(); // Notify the UI to rebuild

    // Get the current date and format it as "DD-MM-YYYY"
    final String currentDate = DateFormat("dd-MM-yyyy").format(DateTime.now());
    //final String currentDate = "02-03-2025";
    // Use the current date in the API URL
    var data = await DbHandler().readData();
    if (data.isNotEmpty) {
      location = data[0]['location']; // Update location
    }
     String apiUrl='';
      if(isSelected){ 
      apiUrl =
        'https://api.aladhan.com/v1/timingsByCity/$currentDate?city=$selectetedDivision&country=Bangladesh';
    print(apiUrl);
      }
      else{ 
      apiUrl =
        'https://api.aladhan.com/v1/timingsByCity/$currentDate?city=$location&country=Bangladesh';
    print(apiUrl);
      }
   

    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        // Extract only the timings part from the API response
        print(data);
        timings = Timings.fromJson(data['data']['timings']);
      } else {
        Get.snackbar("Error", "Failed to fetch prayer timings");
      }
    } catch (e) {
      Get.snackbar("Error", "An error occurred: $e");
    } finally {
      isLoading = false;
      isSelected=false;
      update(); // Notify the UI to rebuild
    }
  }
}
