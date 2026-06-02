import 'package:frontend_vittles/widgets/aju_baju_menu.dart';
import 'package:frontend_vittles/widgets/aju_baju_navigation_bar.dart';
import 'package:frontend_vittles/widgets/item_card.dart';
import 'package:flutter/material.dart';
import 'package:frontend_vittles/widgets/aju_baju_filters.dart';
import '../test_data/my_items.dart';

import 'package:fl_three_state_switch/fl_three_state_switch.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  SwitchState _state = SwitchState.start;

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> drawerKey = GlobalKey();
    return Scaffold(
      key: drawerKey,
      drawer: AjuBajuMenu(drawerKey: drawerKey),
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFFFBFBFD),
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            drawerKey.currentState!.openDrawer();
          },
          child: Image.asset(
            'assets/images/3line.png',
            scale: 3,
          ),
        ),
        title: const Text('15/2 New Texas',
            style: TextStyle(
                color: Color(0xFF000000),
                fontFamily: "Gordita",
                fontWeight: FontWeight.w400,
                fontSize: 14.0,
                fontStyle: FontStyle.normal)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Container(
            height: 38,
            width: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5.0),
            ),
            child: Image.asset(
              'assets/images/Notification.png',
              scale: 3,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: 335.0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 108.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Explore',
                        style: TextStyle(
                            color: Color(0xFF000000),
                            fontFamily: "Gordita",
                            fontWeight: FontWeight.w500,
                            fontSize: 32.0,
                            fontStyle: FontStyle.normal),
                      ),
                      FlThreeStateSwtich(
                        width: 60,
                        height: 25,
                        onChanged: (state) {
                          setState(() {
                            _state = state;
                          });
                        },
                        state: _state,
                        dotColor: Colors.amber,
                        startBackgroundColor: Colors.red,
                        middleBackgroundColor: Colors.green,
                        endBackgroundColor: Colors.blue,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 15),
                  child: Text(
                    'best Outfits for you',
                    style: TextStyle(
                        color: const Color(0xFF000000).withOpacity(0.3),
                        fontFamily: "Gordita",
                        fontWeight: FontWeight.w400,
                        fontSize: 20.0,
                        fontStyle: FontStyle.normal),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 25.5, bottom: 35),
                  child: TextFormField(
                    decoration: InputDecoration(
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: Colors.black.withOpacity(0.5),
                      ),
                      hintText: "Search Items",
                      suffixIcon: const Padding(
                        padding: EdgeInsets.only(right: 9, top: 6, bottom: 6),
                        child: AjuBajuFilter(),
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Container(
                      height: 75.0,
                      width: 71.0,
                      decoration: BoxDecoration(
                          color: Colors.transparent,
                          border:
                              Border.all(color: Colors.black.withOpacity(0.05)),
                          borderRadius: BorderRadius.circular(15.0)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Image.asset(
                            'assets/images/Dress.png',
                            scale: 3,
                          ),
                          Text('Dress',
                              style: TextStyle(
                                  color: Colors.black.withOpacity(0.5),
                                  fontFamily: "Gordita",
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.0,
                                  fontStyle: FontStyle.normal)),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 17),
                      child: Container(
                        height: 75.0,
                        width: 71.0,
                        decoration: BoxDecoration(
                            color: Colors.transparent,
                            border: Border.all(
                                color: Colors.black.withOpacity(0.05)),
                            borderRadius: BorderRadius.circular(15.0)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Image.asset(
                              'assets/images/Shirt.png',
                              scale: 3,
                            ),
                            Text('Shirt',
                                style: TextStyle(
                                    color: Colors.black.withOpacity(0.5),
                                    fontFamily: "Gordita",
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.0,
                                    fontStyle: FontStyle.normal)),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 17),
                      child: Container(
                        height: 75.0,
                        width: 71.0,
                        decoration: BoxDecoration(
                            color: Colors.transparent,
                            border: Border.all(
                                color: Colors.black.withOpacity(0.05)),
                            borderRadius: BorderRadius.circular(15.0)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Image.asset(
                              'assets/images/Pants.png',
                              scale: 3,
                            ),
                            Text('Pants',
                                style: TextStyle(
                                    color: Colors.black.withOpacity(0.5),
                                    fontFamily: "Gordita",
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.0,
                                    fontStyle: FontStyle.normal)),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 17),
                      child: Container(
                        height: 75.0,
                        width: 71.0,
                        decoration: BoxDecoration(
                            color: Colors.transparent,
                            border: Border.all(
                                color: Colors.black.withOpacity(0.05)),
                            borderRadius: BorderRadius.circular(15.0)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Image.asset(
                              'assets/images/Tshirt.png',
                              scale: 3,
                            ),
                            Text('Tshirt',
                                style: TextStyle(
                                    color: Colors.black.withOpacity(0.5),
                                    fontFamily: "Gordita",
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.0,
                                    fontStyle: FontStyle.normal)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    top: 40,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text('New Arrival',
                          style: TextStyle(
                              color: Color(0xFF000000),
                              fontFamily: "Gordita",
                              fontWeight: FontWeight.w500,
                              fontSize: 20.0,
                              fontStyle: FontStyle.normal)),
                      Text('See all',
                          style: TextStyle(
                              color: const Color(0xFF000000).withOpacity(0.5),
                              fontFamily: "Gordita",
                              fontWeight: FontWeight.w400,
                              fontSize: 14.0,
                              fontStyle: FontStyle.normal))
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 28),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (var item in myItemList)
                          Padding(
                            padding: const EdgeInsets.only(right: 7),
                            child: ItemCard(
                                imageAddress: item.imageAddress,
                                itemName: item.imageName,
                                itemPrice: item.imagePrice),
                          ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const AjuBajuNavigation(),
    );
  }
}
