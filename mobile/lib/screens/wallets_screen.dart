import 'package:frontend_vittles/widgets/product_chip.dart';
import 'package:flutter/material.dart';

class Wallets extends StatelessWidget {
  const Wallets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: const Color(0xFFFBFBFD),
        appBar: AppBar(
          iconTheme: const IconThemeData(
            color: Colors.black, //change your color here
          ),
          title: const Text('My Wallets',
              style: TextStyle(
                  color: Color(0xFF000000),
                  fontFamily: "Gordita",
                  fontWeight: FontWeight.w500,
                  fontSize: 20.0,
                  fontStyle: FontStyle.normal)),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: const [
            Icon(
              Icons.more_vert_rounded,
              color: Colors.black,
            )
          ],
        ),
        body: SingleChildScrollView(
          child: Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: 335.0,
              child: Column(
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 50, top: 118, right: 50),
                    child: Container(
                      height: 158.0,
                      width: 275.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15.0),
                        color: Colors.amberAccent,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 98.0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Recent Transactions',
                          style: TextStyle(
                              color: Color(0xFF000000),
                              fontFamily: "Gordita",
                              fontWeight: FontWeight.w500,
                              fontSize: 18.0,
                              fontStyle: FontStyle.normal)),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(
                      top: 24,
                    ),
                    child: Productchip(
                        imageAddress: 'assets/images/common_shirt.png',
                        itemName: 'Casual Shirts',
                        itemdate: '12 May 2023',
                        itemPrice: '\$250'),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(
                      top: 8,
                    ),
                    child: Productchip(
                        imageAddress: 'assets/images/common_shirt.png',
                        itemName: 'Casual Shirts',
                        itemdate: '12 May 2023',
                        itemPrice: '\$250'),
                  )
                ],
              ),
            ),
          ),
        ));
  }
}
