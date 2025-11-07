import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:ramadan_2025/config/text_style/text_style.dart';
import 'package:ramadan_2025/pages/12.choto_sura/controller/choto_sura_controller.dart';
import 'package:ramadan_2025/pages/12.choto_sura/view/choto_sura_main_view.dart';
import 'package:ramadan_2025/pages/6.dua/controller/dua_controller.dart';
import 'package:ramadan_2025/pages/6.dua/view/dua_main_view.dart';

class ChotoSuraView extends StatefulWidget {
  const ChotoSuraView({super.key});

  @override
  State<ChotoSuraView> createState() => _ChotoSuraViewState();
}

class _ChotoSuraViewState extends State<ChotoSuraView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assest/images/jikir_backgroud.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            'ছোট সূরা',
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white, size: 28),
            onPressed: () => Navigator.pop(context),
          ),
          flexibleSpace: Container(
            decoration: BoxDecoration(
             
            ),
          ),
        ),
        body: GetBuilder<ChotoSuraController>(
          init: ChotoSuraController(),
          builder: (con) {
            if (con.choto_sura_model.isEmpty) {
              return Center(child: CircularProgressIndicator(color: Colors.white));
            }
            return Column(
              children: [
                SizedBox(height: 10),
                // Lottie Animation
                Lottie.asset(
                  "assest/images/choto_sura.json",
                  width: 150,
                  height: 150,
                ),
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    itemCount: con.choto_sura_model.length,
                    itemBuilder: (context, index) {
                      final sura = con.choto_sura_model[index];
                      return GestureDetector(
                        onTap: () {
                          Get.to(ChotoSuraMainView(suraModel: sura,));
                        },
                        child: Container(
                          margin: EdgeInsets.only(bottom: 12),
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 6,
                                offset: Offset(2, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      sura.ban_t,
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    BoldText(text: sura.ara_t, color: Colors.green.shade700, fontSize: 14),
                                  ],
                                ),
                              ),
                              Icon(Icons.arrow_forward_ios, color: Colors.green.shade700),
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
