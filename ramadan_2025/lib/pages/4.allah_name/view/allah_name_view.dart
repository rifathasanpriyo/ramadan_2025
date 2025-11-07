import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ramadan_2025/config/colors/colors.dart';
import 'package:ramadan_2025/config/text_style/text_style.dart';
import 'package:ramadan_2025/pages/4.allah_name/controller/allah_name_controller.dart';
import 'package:ramadan_2025/pages/4.allah_name/model/allah_name_model.dart';

class AllahNameView extends StatefulWidget {
  const AllahNameView({super.key});

  @override
  State<AllahNameView> createState() => _AllahNameViewState();
}

class _AllahNameViewState extends State<AllahNameView> {
  @override
  Widget build(BuildContext context) {
    return Container(
       decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assest/images/jikir_backgroud.png"),
              fit: BoxFit.cover)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
        backgroundColor: Colors.transparent,
          title: NormalText(
              text: "আল্লাহর নাম", color: Colors.white, fontSize: 20),
          iconTheme: IconThemeData(
            color: Colors.white,
          ),
        ),
        body: GetBuilder<AllahNameController>(
            init: AllahNameController(),
            builder: (controller) {
              if (controller.allahName.isEmpty) {
                return Center(child: CircularProgressIndicator());
              }
              return ListView.builder(
                  itemCount: controller.allahName.length,
                  itemBuilder: (context, index) {
                    final allahName = controller.allahName[index];
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
  padding: const EdgeInsets.all(12),
  decoration: BoxDecoration(
    color: Colors.white.withOpacity(0.15), // Semi-transparent for glass effect
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.1),
        blurRadius: 12,
        offset: const Offset(4, 6),
      ),
    ],
    border: Border.all(color: Colors.white.withOpacity(0.3), width: 1.2),
  ),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(24),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8), // Frosted glass effect
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Top Row: Number, Transliteration & Arabic Name
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// Number & Transliteration
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Color(0xFF00C6FF), Color(0xFF007BFF)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      allahName.number.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    allahName.transliteration,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ],
              ),

              /// Arabic Name
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFf7971e), Color(0xFFffd200)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(2, 4),
                    ),
                  ],
                ),
                child: Text(
                  allahName.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// Meaning Section
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.lightbulb, color: Colors.amber, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Meaning: ${allahName.meaning}",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ),
),
                    );
                  });
            }),
      ),
    );
  }
}
