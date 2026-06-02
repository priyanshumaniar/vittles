import "package:flutter/material.dart";
import 'package:frontend_vittles/utils/route_constants.dart';

class Onboarding2 extends StatelessWidget {
  const Onboarding2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFBFBFD),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(
          color: Colors.black, //change your color here
        ),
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
                  'assets/images/onboarding2.png',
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
                      'Make Payment',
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
                      'Payment is the transfer of money services in exchange product or Payments typically made terms agreed.',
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
                    Navigator.pushNamed(context, onboarding3Route);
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
                              "assets/images/arrow2.png",
                              height: 12.83,
                              width: 5.83,
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.only(left: 4.17, top: 2.5),
                            child: Image.asset(
                              "assets/images/arrow.png",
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
