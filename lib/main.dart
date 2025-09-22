import 'package:device_preview/device_preview.dart';
// import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:note/splash.dart';
// import 'screens/splash_screen.dart';
// import 'package:curved_navigation_bar/curved_navigation_bar.dart';

void main() => runApp(
  DevicePreview(
    // enabled: !kReleaseMode,
    builder: (context) => MyNotesApp(), // Wrap your app
  ),
);

class MyNotesApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Notes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF4e010b),
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Color(0xFF4e010b)),
        scaffoldBackgroundColor: Colors.white,
      ),
      // home: CurvedBottomBarDemo(),
      home: SplashScreen(),
    );
  }
}
// class CurvedBottomBarDemo extends StatefulWidget {
//   @override
//   _CurvedBottomBarDemoState createState() => _CurvedBottomBarDemoState();
// }
//
// class _CurvedBottomBarDemoState extends State<CurvedBottomBarDemo> {
//   int _selectedIndex = 0;
//
//   final _pages = [
//     Center(child: Text("Home", style: TextStyle(fontSize: 24))),
//     Center(child: Text("Search", style: TextStyle(fontSize: 24))),
//     Center(child: Text("Profile", style: TextStyle(fontSize: 24))),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[200],
//       body: _pages[_selectedIndex],
//       bottomNavigationBar: CurvedNavigationBar(
//         backgroundColor: Colors.transparent,
//         color: Color(0xFF4e010b), // Dark red
//         buttonBackgroundColor: Colors.white,
//         animationDuration: Duration(milliseconds: 300),
//         index: _selectedIndex,
//         onTap: (index) {
//           setState(() {
//             _selectedIndex = index;
//           });
//         },
//         items: <Widget>[
//           Icon(Icons.home, size: 30, color: Colors.white),
//           Icon(Icons.search, size: 30, color: Colors.white),
//           Icon(Icons.person, size: 30, color: Colors.white),
//         ],
//       ),
//     );
//   }
// }

