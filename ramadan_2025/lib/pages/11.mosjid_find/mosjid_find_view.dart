import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:geolocator/geolocator.dart';

class MosqueWebView extends StatefulWidget {
  @override
  _MosqueWebViewState createState() => _MosqueWebViewState();
}

class _MosqueWebViewState extends State<MosqueWebView> {
  late final WebViewController controller;
  String url = 'https://www.google.com/maps/search/mosque+near+me/';

  @override
  void initState() {
    super.initState();
    _initializeController();
    _setLocation();
  }

  void _initializeController() {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // You can show a progress indicator here if needed.
          },
          onPageStarted: (String url) {
            debugPrint('Page started loading: $url');
          },
          onPageFinished: (String url) {
            debugPrint('Page finished loading: $url');
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint('Error: ${error.description}');
          },
        ),
      )
      ..loadRequest(Uri.parse(url));
  }

  Future<void> _setLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Location services are disabled.')),
      );
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Location permissions are denied.')),
        );
        return;
      }
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    setState(() {
      url =
          'https://www.google.com/maps/search/mosque/@${position.latitude},${position.longitude},15z/';
      controller.loadRequest(Uri.parse(url)); // Reload with current location
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 93, 178, 96),
        title:  Text('Mosques Near Me',style: TextStyle( 
        color: Colors.white,
      ),),

        //  leading: IconButton(
        //   icon: Icon(Icons.arrow_back,color: Colors.white,),
        //   onPressed: () => Navigator.pop(context),
        // ),
         automaticallyImplyLeading: false,
      ),
      body: WebViewWidget(controller: controller),
    );
  }
}
