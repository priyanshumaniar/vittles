import 'package:frontend_vittles/screens/favourite_screens.dart';
import 'package:frontend_vittles/screens/home_screen.dart';
import 'package:frontend_vittles/screens/my_orders_screen.dart';
import 'package:frontend_vittles/screens/profile_screen.dart';
import 'package:flutter/material.dart';

import '../utils/route_constants.dart';

class AjuBajuNavigation extends StatefulWidget {
  const AjuBajuNavigation({super.key});

  @override
  State<AjuBajuNavigation> createState() => _AjuBajuNavigationState();
}

class _AjuBajuNavigationState extends State<AjuBajuNavigation> {
  int currentIndex = 0;
  final screens = [
    const Home(),
    const MyOrders(),
    const Favourite(),
    const Profile()
  ];

  @override
  Widget build(BuildContext context) {
    screens[currentIndex];
    return BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFF67952),
        unselectedItemColor: Colors.black.withOpacity(0.5),
        showUnselectedLabels: false,
        currentIndex: currentIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Liked',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushNamed(context, homeRoute);
              break;
            case 1:
              Navigator.pushNamed(context, myOrdersRoute);
              break;
            case 2:
              Navigator.pushNamed(context, favouriteRoute);
              break;
            case 3:
              Navigator.pushNamed(context, profileRoute);
              break;
            default:
          }
          setState(() {
            currentIndex = index;
          });
        });

  }
}
