import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:math';
import 'dart:async'; // Add this import

class QiblaCompass extends StatefulWidget {
  @override
  _QiblaCompassState createState() => _QiblaCompassState();
}

class _QiblaCompassState extends State<QiblaCompass> {
  double? _deviceHeading;
  double? _qiblaAngle;
  StreamSubscription<CompassEvent>? _compassSubscription;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
    _listenToCompass();
  }

  @override
  void dispose() {
    _compassSubscription?.cancel(); // Cancel subscription
    super.dispose();
  }

  Future<void> _checkPermissions() async {
    final status = await Permission.location.request();
    if (status.isGranted) {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      if (mounted) { // Ensure widget is still mounted
        setState(() {
          _qiblaAngle = _calculateQiblaDirection(
            position.latitude,
            position.longitude,
          );
        });
      }
    }
  }

  void _listenToCompass() {
    _compassSubscription = FlutterCompass.events?.listen((event) {
      if (mounted) { // Prevent setState after disposal
        setState(() {
          _deviceHeading = event.heading;
        });
      }
    });
  }

  double _calculateQiblaDirection(double lat, double lng) {
    const kaabaLat = 21.422487;
    const kaabaLng = 39.826206;

    double delta = kaabaLng - lng;
    double y = sin(delta * (pi / 180));
    double x = cos(lat * (pi / 180)) * tan(kaabaLat * (pi / 180)) -
        sin(lat * (pi / 180)) * cos(delta * (pi / 180));

    return atan2(y, x) * (180 / pi);
  }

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
            'Qibla Compass',
            style: TextStyle(color: Colors.white),
          ),
          //centerTitle: true,
        //     leading: IconButton(
        //   icon: Icon(Icons.arrow_back,color: Colors.white,),
        //   onPressed: () => Navigator.pop(context),
        // ),
        ),
        
        body: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
      // Use ternary operator for conditional rendering
      _deviceHeading != null && _qiblaAngle != null
          ? Column(
              children: [
                Transform.rotate(
                  angle: (_deviceHeading! - _qiblaAngle!) * (pi / 180) * -1,
                  child: Image.asset(
                    'assest/images/compass2.png', // Fixed typo: 'assest' → 'assets'
                    width: 400,
                    height: 400,
                  ),
                ),
                SizedBox(height: 20),
                Text('Qibla Direction: ${_qiblaAngle?.toStringAsFixed(2)}°',style: TextStyle( 
                  color: Colors.white
                ),),
              ],
            )
          : CircularProgressIndicator(), // Show loader while loading
        ],
      ),
        ),
      ),
    );
  }
}