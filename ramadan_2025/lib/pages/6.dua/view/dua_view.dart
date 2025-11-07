import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:ramadan_2025/config/text_style/text_style.dart';
import 'package:ramadan_2025/pages/6.dua/controller/dua_controller.dart';
import 'package:ramadan_2025/pages/6.dua/view/dua_main_view.dart';

class DuaView extends StatefulWidget {
  const DuaView({super.key});

  @override
  State<DuaView> createState() => _DuaViewState();
}

class _DuaViewState extends State<DuaView> {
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
          title: Text(
            'Dua',
            style: TextStyle(color: Colors.white),
          ),
          //centerTitle: true,
            leading: IconButton(
          icon: Icon(Icons.arrow_back,color: Colors.white,),
          onPressed: () => Navigator.pop(context),
        ),
        ),
        body: GetBuilder<DuaController>(
          init: DuaController(),
          builder: (con){ 
            if(con.dua_model.isEmpty){ 
              return Center(child: CircularProgressIndicator());
            }
            return         
            Column( 
          children: [ 
             Center(
               child: Lottie.asset("assest/images/dua.json",
                      width: 250, height: 250),
             ),
           
              Expanded(
                child: ListView.builder(
                 itemCount: con.dua_model.length,
                 itemBuilder: (context,index){ 
                   final dua = con.dua_model[index];
                  return   Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () {
                       Get.to(DuaMainView(duaDoc: dua,));
                      },
                      child: Container(
                        padding: EdgeInsets.all(8),
                                  width: 340,
                                  decoration: BoxDecoration( 
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10)
                                  ),
                                  child:Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start, 
                                        children: [ 
                                          Text(dua.banT,style: TextStyle( 
                                            color: Colors.black,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w400
                                          ),),
                                      BoldText(text: dua.araT, color: Colors.black, fontSize: 14),
                                           
                                        ],
                                      ),
                                      Icon(Icons.arrow_forward)
                                    ],
                                  ),
                      ),
                    ),
                  );
                }),
              ),
             
          ],
        );
          }
          
          )
        
        

    )
    );
  }
}