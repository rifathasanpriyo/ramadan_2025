import 'dart:convert';

import 'package:get/get.dart';
import 'package:ramadan_2025/pages/4.allah_name/model/allah_name_model.dart';
import 'package:http/http.dart' as http;

class AllahNameController extends GetxController {
  List<AllahName> allahName = []; // List to store AllahName objects
  var isLoading = true.obs; // Observable loading state


@override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
allahNameApi();

  }
  void allahNameApi() async {
    isLoading.value = true; // Set loading to true
    try {
      final response = await http.get(Uri.parse("https://api.aladhan.com/v1/asmaAlHusna"));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['data'] != null) {
          allahName = List<AllahName>.from(
            data['data'].map((item) => AllahName.fromJson(item)),
          );
          update(); // Notify UI about data update
        }
      } else {
        Get.snackbar("Error", "Failed to fetch 99 Names of Allah");
      }
    } catch (e) {
      Get.snackbar("Error", "An error occurred: $e");
    } finally {
      isLoading.value = false; // Set loading to false
    }
  }
}
