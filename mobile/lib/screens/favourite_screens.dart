import 'package:frontend_vittles/widgets/item_card.dart';
import '../widgets/aju_baju_navigation_bar.dart';
import 'package:flutter/material.dart';

class Favourite extends StatelessWidget {
  const Favourite({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFFFBFBFD),
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: Colors.black, //change your color here
        ),
        title: const Text('Favourite',
            style: TextStyle(
                color: Color(0xFF000000),
                fontFamily: "Gordita",
                fontWeight: FontWeight.w500,
                fontSize: 20.0,
                fontStyle: FontStyle.normal)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: 335,
              child: Column(
                children: [
                  GridView.count(
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 18,
                    shrinkWrap: true,
                    childAspectRatio: 154 / 190,
                    crossAxisCount: 2,
                    children: const [
                      ItemCard(
                          imageAddress: 'assets/images/Shirt1.png',
                          itemName: 'X Large',
                          itemPrice: 1),
                      ItemCard(
                          imageAddress: 'assets/images/Shirt1.png',
                          itemName: 'X Large',
                          itemPrice: 1),
                      ItemCard(
                          imageAddress: 'assets/images/Shirt1.png',
                          itemName: 'X Large',
                          itemPrice: 1),
                      ItemCard(
                          imageAddress: 'assets/images/Shirt1.png',
                          itemName: 'X Large',
                          itemPrice: 1),
                      ItemCard(
                          imageAddress: 'assets/images/Shirt1.png',
                          itemName: 'X Large',
                          itemPrice: 1),
                      ItemCard(
                          imageAddress: 'assets/images/Shirt1.png',
                          itemName: 'X Large',
                          itemPrice: 1),
                      ItemCard(
                          imageAddress: 'assets/images/Shirt1.png',
                          itemName: 'X Large',
                          itemPrice: 1),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
            bottomNavigationBar: const AjuBajuNavigation(),
    );
  }
}
