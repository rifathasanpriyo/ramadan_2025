import 'package:flutter/material.dart';
import 'package:ramadan_2025/pages/12.choto_sura/model/choto_sura_model.dart';
import 'package:ramadan_2025/pages/6.dua/model/dua_model.dart';

class ChotoSuraMainView extends StatelessWidget {
  final ChotoSuraModel suraModel;
  const ChotoSuraMainView({Key? key, required this.suraModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
       decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assest/images/jikir_backgroud.png"),
              fit: BoxFit.cover)
              ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title:  Text(suraModel.ban_t,style: TextStyle( 
            color: Colors.white
          ),),
             leading: IconButton(
          icon: Icon(Icons.arrow_back,color: Colors.white,),
          onPressed: () => Navigator.pop(context),
        ),
          
          ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container( 
                padding: EdgeInsets.all(6),
                //height: 200,
                width: 400,
              decoration: BoxDecoration( 
                image: DecorationImage(image: AssetImage("assest/images/dua_bar.png"),
                fit: BoxFit.fill
                
                ),
                borderRadius: BorderRadius.circular(10)
              ),
              child: Column( 
                children: [ 
                  Text(suraModel.ara, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold,color: Colors.white)),
              const SizedBox(height: 12),
              Text(suraModel.ban, style: const TextStyle(fontSize: 16,color: Colors.white)),
              //Text(duaDoc.araU, style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 12),
              // Text(duaDoc.banOrth, style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic,color: Colors.white)),
              // const SizedBox(height: 12),
              // // Text(duaDoc.banT, style: const TextStyle(fontSize: 16)),
              // const SizedBox(height: 12),
                ],
              ),
              ),
              // Text(duaDoc.araU, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              // const SizedBox(height: 12),
              // Text(duaDoc.banU, style: const TextStyle(fontSize: 16)),
              // //Text(duaDoc.araU, style: const TextStyle(fontSize: 18)),
              // const SizedBox(height: 12),
              // Text(duaDoc.banOrth, style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic)),
              // const SizedBox(height: 12),
              // // Text(duaDoc.banT, style: const TextStyle(fontSize: 16)),
              // const SizedBox(height: 12),
              
            ],
          ),
        ),
      ),
    );
  }
}