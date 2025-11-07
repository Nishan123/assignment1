import 'package:first_assignment/add.dart';
import 'package:first_assignment/area_circle.dart';
import 'package:first_assignment/area_square.dart';
import 'package:first_assignment/counter.dart';
import 'package:first_assignment/subtract.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        appBarTheme:AppBarTheme(centerTitle: true, titleTextStyle: TextStyle(fontWeight:FontWeight.bold,color:Colors.black, fontSize:22))
      ),
      home: const HomePage(),
    );
  }
}

class _HomePageState extends State<HomePage> {
  final List<Widget> screens = [
    Add(),
    Subtract(),
    AreaSquare(),
    AreaCircle(),
    Counter(),
  ];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedIconTheme: IconThemeData(color:Colors.blue,),
        unselectedIconTheme: IconThemeData(color:Colors.black38),
        selectedLabelStyle: TextStyle(color: Colors.blue),
        unselectedLabelStyle: TextStyle(color:Colors.black38),
        showSelectedLabels: true,
        showUnselectedLabels: true,
        elevation: 5,
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Add"),
          BottomNavigationBarItem(icon: Icon(Icons.remove), label: "Sub"),
          BottomNavigationBarItem(icon: Icon(Icons.square_outlined), label: "Square"),
          BottomNavigationBarItem(icon: Icon(Icons.circle_outlined), label: "Circle"),
          BottomNavigationBarItem(
            icon: Icon(Icons.exposure_minus_1),
            label: "Counter",
          ),
        ],
      ),
      body: screens[selectedIndex],
    );
  }
}
