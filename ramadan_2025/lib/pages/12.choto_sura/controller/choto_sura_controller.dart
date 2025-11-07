import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:ramadan_2025/pages/12.choto_sura/model/choto_sura_model.dart';
import 'package:ramadan_2025/pages/3.ramadan_time/model/ramadan_time_model.dart';
import 'package:ramadan_2025/pages/6.dua/model/dua_model.dart';

class ChotoSuraController extends GetxController { 
List<ChotoSuraModel> choto_sura_model = [ ];

@override
  void onInit() {
    // TODO: implement onInit
    fatchDua();
    super.onInit();
  }
void fatchDua()async{ 
  try{ 

var snapshot = await FirebaseFirestore.instance.collection("sura").get();
print("Snapshot size: ${snapshot.size}"); 
 snapshot.docs.forEach((doc) {
      print("Document data: ${doc.data()}"); // Debug each document
    });
    choto_sura_model = snapshot.docs.map((doc)=>ChotoSuraModel.fromMap(doc.data() as Map<String, dynamic>)).toList();
    print("Mapped Dua : $choto_sura_model");
    update();
}catch(e){ 
  print("Error fetching dua:$e");
}



  }




}