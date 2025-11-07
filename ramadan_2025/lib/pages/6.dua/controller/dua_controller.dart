import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:ramadan_2025/pages/3.ramadan_time/model/ramadan_time_model.dart';
import 'package:ramadan_2025/pages/6.dua/model/dua_model.dart';

class DuaController extends GetxController { 
List<DuaModel> dua_model = [ ];

@override
  void onInit() {
    // TODO: implement onInit
    fatchDua();
    super.onInit();
  }
void fatchDua()async{ 
  try{ 

var snapshot = await FirebaseFirestore.instance.collection("Dua").get();
print("Snapshot size: ${snapshot.size}"); 
 snapshot.docs.forEach((doc) {
      print("Document data: ${doc.data()}"); // Debug each document
    });
    dua_model = snapshot.docs.map((doc)=>DuaModel.fromMap(doc.data() as Map<String, dynamic>)).toList();
    print("Mapped Dua : $dua_model");
    update();
}catch(e){ 
  print("Error fetching dua:$e");
}



  }




}