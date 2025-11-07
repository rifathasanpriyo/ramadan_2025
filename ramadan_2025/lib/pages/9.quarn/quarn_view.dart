import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'dart:ui';
class QuarnView extends StatefulWidget {

  final String quanUrl;
  final String appTitle;
  //const QuarnView({super.key});
   QuarnView({required this.quanUrl, required this.appTitle});
  @override
  _QuarnView createState() => _QuarnView();
}

class _QuarnView extends State<QuarnView> {
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text(widget.appTitle,style: const TextStyle( 
          color: Colors.white
        ),),
          leading: IconButton(
          icon: Icon(Icons.arrow_back,color: Colors.white,),
          onPressed: () => Navigator.pop(context),
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(
              Icons.bookmark,
              color: Colors.white,
              semanticLabel: 'Bookmark',
            ),
            onPressed: () {
              _pdfViewerKey.currentState?.openBookmarkView();
            },
          ),
        ],
      ),
      body: SfPdfViewer.network(
        widget.quanUrl,
        key: _pdfViewerKey,
      ),
    );
  }
}