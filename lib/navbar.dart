import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:salmajat/DriverPage.dart';
import 'package:salmajat/profile.dart';
import 'package:salmajat/search.dart';
import 'package:salmajat/home.dart';

class navbar extends StatefulWidget {
  const navbar({super.key});

  @override
  State<navbar> createState() => _navbarState();
}

class _navbarState extends State<navbar> {
  var _selectedIndex=0;
  final List Screens = [Home(), DriverPage(), Search(), Profile()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        color: Colors.yellow[500],
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 15.0,
            vertical: 18,
          ),
          child: GNav(
            backgroundColor: Colors.yellow,
            color: Colors.black,
            activeColor: Colors.white,
            tabBackgroundColor: Colors.amber.shade500,
            gap: 8,
            padding: EdgeInsets.all(16),
            tabs: [
              GButton(
                icon: Icons.home,
                text: 'Home',
              ),
              GButton(
                icon: Icons.car_repair,
                text: 'Driver',
              ),
              GButton(
                icon: Icons.search,
                text: 'Search',
              ),
              GButton(
                icon: Icons.person_rounded,
                text: 'Profile',
              ),
            ],
            selectedIndex: _selectedIndex,
            onTabChange: (index) {
              setState(() {
                _selectedIndex=index;
              });
            },
          ),
        ),
      ),
      body: Container(child:Screens.elementAt(_selectedIndex),),
      

    );
  }
}
