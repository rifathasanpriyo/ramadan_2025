import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:ramadan_2025/pages/0.location_select_screen/db_handeler.dart';
import 'package:ramadan_2025/pages/3.ramadan_time/model/ramadan_time_model.dart';

class RamadanTimeController  extends GetxController { 
List<RamadanTimeModel> ramadan_time_model = [];
 String location = '';
@override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fatchRamdanTime();
  }

void fatchRamdanTime() async { 
  try {
    var data = await DbHandler().readData();
    if (data.isNotEmpty) {
      location = data[0]['location']; // Update location
    }

    // Order documents by 'siral' in ascending order (1, 2, 3, ...)
    var snapshot = await FirebaseFirestore.instance
        .collection("Dhaka2025")
        .orderBy('siral', descending: false) // Change to true for descending order
        .get();

    print("Snapshot size: ${snapshot.size}");
    snapshot.docs.forEach((doc) => print("Document data: ${doc.data()}"));

    ramadan_time_model = snapshot.docs
        .map((doc) => RamadanTimeModel.fromMap(doc.data() as Map<String, dynamic>))
        .toList();

    print("Mapped Ramadan Time Models: $ramadan_time_model");
    update();
  } catch (e) {
    print("Error fetching Ramadan time: $e");
  }
}



}