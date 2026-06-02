import "package:flutter/material.dart";
import 'package:frontend_vittles/utils/route_constants.dart';

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFBFBFD),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: TextButton(
              onPressed: () {
                Navigator.pushNamed(context, loginRoute);
              },
              child: const Text(
                "Skip",
                style: TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 50.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/onboarding1.png',
                  // E:\Vittles_Recipe\frontend_vittles\assets
                  height: 300.0,
                ),
                const SizedBox(
                  height: 38.46,
                ),
                Container(
                  height: 30.0,
                  width: 181.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(0.0),
                  ),
                  child: const Center(
                    child: Text(
                      'Choose Product',
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                Container(
                  height: 69.0,
                  width: 332.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(0.0),
                  ),
                  child: const Center(
                    child: Text(
                      'A product is the item offered for sale. A product can be a service or an item. It can be physical or in virtual or cyber form.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Gordita',
                        fontSize: 14.0,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 35,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, onboarding2Route);
                  },
                  child: Container(
                    height: 59.0,
                    width: 218.0,
                    decoration: BoxDecoration(
                      color: const Color(0xffF67952),
                      borderRadius: BorderRadius.circular(133.0),
                    ),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            'Next',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Gordita',
                              fontSize: 16.0,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.only(left: 8.08, top: 2.5),
                            child: Image.asset(
                              "assets/images/onboarding1.png",
                              height: 12.83,
                              width: 5.83,
                            ),
                          ),
                        ]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
