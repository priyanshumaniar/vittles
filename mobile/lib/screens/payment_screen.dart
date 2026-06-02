import 'package:frontend_vittles/utils/route_constants.dart';
import 'package:flutter/material.dart';

class Payment extends StatelessWidget {
  const Payment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 100.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 208.74,
                      height: 208.74,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFF67952),
                            width: 15,
                            style: BorderStyle.solid,
                          )),
                      child: Center(
                        child: CircleAvatar(
                          radius: 40,
                          backgroundColor: const Color(0xffFFE9E2),
                          child: Image.asset(
                            'assets/images/VectorTick.png',
                            width: 39.17,
                            height: 28.33,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 84.93,
                    ),
                    Positioned(
                      top: 490.0,
                      left: 96.0,
                      child: Container(
                        height: 30.0,
                        width: 247.0,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(0.0),
                        ),
                        child: const Center(
                          child: Text(
                            'Congratulations!!!',
                            style: TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Positioned(
                      top: 530.0,
                      left: 21.0,
                      child: Container(
                        height: 69.0,
                        width: 332.0,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(0.0),
                        ),
                        child: const Center(
                          child: Text(
                            'Payment is the transfer of money services in exchange product or Payments.',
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
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              Column(
                children: [
                  GestureDetector(
                    onTap: () {Navigator.pushNamed(context, 'Receipt Route');},
                    child: Container(
                      height: 59.0,
                      width: 218.0,
                      decoration: BoxDecoration(
                        color: const Color(0xffF67952),
                        borderRadius:
                            BorderRadius.circular(59.0), // Make it circular
                      ),
                      child: const Center(
                        child: Text(
                          'Get Your Receipt',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Gordita',
                            fontSize: 16.0,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  GestureDetector(
                    onTap: () {Navigator.pushNamed(context, homeRoute);},
                    child: Container(
                      height: 59.0,
                      width: 218.0,
                      decoration: BoxDecoration(
                        color: const Color(0xffFFE9E2),
                        borderRadius:
                            BorderRadius.circular(59.0), // Make it circular
                      ),
                      child: const Center(
                        child: Text(
                          'Back To Home',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Gordita',
                            fontSize: 16.0,
                            fontWeight: FontWeight.w500,
                            color: Color(0xffF67952),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
