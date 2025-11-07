import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:ramadan_2025/pages/1.first_home_screen/first_home_screen_view.dart';
import 'package:ramadan_2025/pages/11.mosjid_find/mosjid_find_view.dart';
import 'package:ramadan_2025/pages/12.choto_sura/view/choto_sura_view.dart';
import 'package:ramadan_2025/pages/4.allah_name/view/allah_name_view.dart';
import 'package:ramadan_2025/pages/7.kihbla/kibhla_view.dart';
import 'package:ramadan_2025/pages/9.quarn/quarn_view.dart';
import 'package:ramadan_2025/pages/9.quarn/quran_main_view.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // ✅ List of pages for navigation
  final List<Widget> _screens = [
    const FirstHomeScreenView(), // Home Screen
            QiblaCompass(),
    QuranMainView(),
    MosqueWebView(),
   AllahNameView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex, // Keeps state of screens
        children: _screens,
      ),
      bottomNavigationBar: StyleProvider(
        style: Style(),
        child: ConvexAppBar(
          style: TabStyle.fixedCircle,
          backgroundColor:  Color.fromARGB(255, 39, 184, 20),
          activeColor: Colors.amber,
          color: Colors.white,
          items: [
            const TabItem(icon: Icons.home, title: 'হোম'),
            const TabItem(icon: ImageIcon(
        AssetImage('assest/images/qibla.png'), // Replace with your asset path
        color: Color.fromRGBO(255, 255, 255, 1),
      ), title: 'কম্পাস'),
            TabItem(icon: Image.asset(
    'assest/images/quran.png',
    width: 30,  // Adjust size as needed
    height: 30,
  ), title: ''),
            const TabItem(icon: Icons.location_on, title: 'মসজিদ'),
              const TabItem(icon: ImageIcon(
        AssetImage('assest/images/allah (1).png'), // Replace with your asset path
        color: Color.fromRGBO(255, 255, 255, 1),
      ), title: 'আল্লাহ')
          ],
          initialActiveIndex: _selectedIndex,
          onTap: (int index) {
            setState(() {
              _selectedIndex = index; // ✅ Change screen on tap
            });
          },
        ),
      ),
    );
  }
}

class Style extends StyleHook {
  @override
  double get activeIconSize => 50;

  @override
  double get activeIconMargin => 10;

  @override
  double get iconSize => 30;

  @override
  TextStyle textStyle(Color color, String? fontFamily) {
    return TextStyle(color: color, fontSize: 12, fontFamily: fontFamily);
  }
}

// Dummy Screens for other tabs:



// class DashboardScreen extends StatelessWidget {
//   const DashboardScreen({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return const Center(child: Text('ছোট সূরা'));
//   }
// }
