import 'package:frontend_vittles/screens/my_cart_screen.dart';
import "package:flutter/material.dart";
import 'package:frontend_vittles/widgets/aju_baju_button.dart';
import 'package:frontend_vittles/utils/route_constants.dart';
import 'package:frontend_vittles/test_data/my_cart.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff0ecf4),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(
          color: Colors.black, //change your color here
        ),centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(
            'assets/images/S1.png',
            scale: 3,
          ),
        ),
        actions: [
          Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(
                  0xffFFFFFF), // Replace with your desired container style
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/Heart.png',
                scale: 3,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 363.0906066894531,
                    width: 272.64569091796875,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(0),
                    ),
                    child: Image.asset(
                      'assets/images/Shirt1.png',
                      scale: 3,
                    ),
                  ),
                ],
              ),
              Container(
                width: 375,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(45.0),
                    topRight: Radius.circular(45.0),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(21, 29.17, 19, 32.15),
                  child: Column(
                    children: [
                      const Row(
                        children: [
                          Text(
                            'Casual Henley Shirts',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(width: 90),
                          Text(
                            '\$175',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.only(top: 16.53),
                        child: Text(
                          'A Henley shirt is a collarless pullover shirt, by a round neckline and a placket about 3 to 5 inches (8 to 13 cm) long and usually having 2–5 buttons.',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      const SizedBox(height: 25.44),
                      const Row(
                        children: [
                          Text(
                            'Colors',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 18.55,
                      ),
                      Row(
                        children: [
                          Container(
                            height: 24,
                            width: 24,
                            decoration: const BoxDecoration(
                              color: Color(0xffBEE8EA),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 13),
                          Container(
                            height: 24,
                            width: 24,
                            decoration: const BoxDecoration(
                              color: Color(0xff141B4A),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 13),
                          Container(
                            height: 24,
                            width: 24,
                            decoration: const BoxDecoration(
                              color: Color(0xffCEE3F5),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 13),
                          Container(
                            height: 24,
                            width: 24,
                            decoration: const BoxDecoration(
                              color: Color(0xffF4E5C3),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 21.46,
                      ),
                      AjuBajuButton(
                        buttonName: 'Add to Cart',
                        onTap: () {
                          Navigator.pushNamed(context, myCartRoute,
                              arguments: MyCartArgs(myCart));
                        },
                        height: 55,
                        width: 253,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
