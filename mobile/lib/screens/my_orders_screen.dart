import "package:flutter/material.dart";
import '../widgets/aju_baju_navigation_bar.dart';
import '../widgets/myorderschip.dart';

class MyOrders extends StatelessWidget {
  const MyOrders({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xffFBFBFD),
        elevation: 0,
        iconTheme: const IconThemeData(
            color: Colors.black, //change your color here
          ),
        centerTitle: true,
        title: const Text(
          "My Orders",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(32.69),
          child: Center(
            child: SizedBox(
              width: 335,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        'Completed',
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w400,
                          color: Color(0xffF67952),
                        ),
                      ),
                      Text(
                        'Cancelled',
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 14.85,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      width: 168,
                      height: 10,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(19.5),
                          color: const Color(0xffF67952)),
                    ),
                  ),
                  const SizedBox(
                    height: 52.5,
                  ),
                  const MyOrderChip(
                      imageAddress: 'assets/images/clothe1.png',
                      itemName: 'Henley Shirts',
                      itemPrice: '\$250',
                      itemdate: 'Today'),
                  const SizedBox(
                    height: 13,
                  ),
                  const MyOrderChip(
                      imageAddress: 'assets/images/cartObjImage2.png',
                      itemName: 'Casual Shirts',
                      itemPrice: '\$145',
                      itemdate: '20 Jan’2021'),
                  const SizedBox(
                    height: 13,
                  ),
                  const MyOrderChip(
                      imageAddress: 'assets/images/cartObjImage3.png',
                      itemName: 'Casual Nolin',
                      itemPrice: '\$225',
                      itemdate: '20 Mar’2021'),
                  const SizedBox(
                    height: 13,
                  ),
                  const MyOrderChip(
                      imageAddress: 'assets/images/cartObjImage4.png',
                      itemName: 'Casual Nolin',
                      itemPrice: '\$225',
                      itemdate: '20 Mar’2021'),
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

myorderschip(
    {required String imageAddress,
    required String itemName,
    required String itemdate,
    required String itemPrice}) {}
