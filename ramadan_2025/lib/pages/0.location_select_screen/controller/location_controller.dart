import 'package:get/get.dart';
import 'package:ramadan_2025/pages/0.location_select_screen/db_handeler.dart';

class LocationController extends GetxController{ 
  String  location='' ;
  bool isloading=true;
@override
  void onInit() {
    // TODO: implement onInit
    fatchLocation();
    super.onInit();
  }

  void fatchLocation()async{ 
   try {
      var data = await DbHandler().readData();
      if (data.isNotEmpty) {
        location = data[0]['location']; // Update location
      }
    } catch (e) {
      print("Error fetching data: $e");
    } finally {
      isloading = false; // Set loading to false
      update(); // Trigger UI updates
    }
  }
}