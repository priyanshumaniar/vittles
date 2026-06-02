import 'package:frontend_vittles/utils/route_constants.dart';
import 'package:frontend_vittles/widgets/address_card.dart';
import 'package:frontend_vittles/widgets/payment_gateway_card.dart';
import 'package:flutter/material.dart';

import '../classes/address_obj.dart';
import '../utils/constants.dart';

class CheckoutArgs {
  final List<AddressObj> myaddress;
  final int subtotal;
  const CheckoutArgs(this.myaddress, {required this.subtotal});
}

class Checkout extends StatefulWidget {
  final List<AddressObj> myaddress;
  final int subtotal;
  const Checkout(this.myaddress, {super.key, required this.subtotal});

  @override
  State<Checkout> createState() => _CheckoutState();
}

class _CheckoutState extends State<Checkout> {
  late List<bool> adressStates;
  late List<bool> payentMethodBool;

  bool checkpaymentbool() {
    return payentMethodBool.contains(true);
  }

  int deliveryCharges = 50;
  @override
  void initState() {
    adressStates = widget.myaddress.map((item) => false).toList();
    adressStates[0] = true;
    payentMethodBool = payentMethods.map((item) => false).toList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFD),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(
          color: Colors.black, //change your color here
        ),
        title: const Text("Checkout",
            style: TextStyle(
              color: Color(0xFF000000),
              fontWeight: FontWeight.w500,
              fontFamily: "Gordita",
              fontStyle: FontStyle.normal,
              fontSize: 20.0,
            )),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(41.0),
        child: SingleChildScrollView(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              alignment: Alignment.centerLeft,
              margin: const EdgeInsets.only(bottom: 25),
              width: 335,
              decoration: const BoxDecoration(
                color: Color(0xFFFBFBFD),
                shape: BoxShape.rectangle,
              ),
              child: const Text('Delivery address',
                  style: TextStyle(
                    color: Color(0xFF000000),
                    fontWeight: FontWeight.w500,
                    fontFamily: "Gordita",
                    fontStyle: FontStyle.normal,
                    fontSize: 18.0,
                  )),
            ),
            for (var i = 0; i < widget.myaddress.length; i++)
              AddressCard(widget.myaddress[i], isSelected: adressStates[i],
                  onStateChanged: (val) {
                setState(() {
                  adressStates = adressStates.map((item) {
                    return false;
                  }).toList();
                  adressStates[i] = true;
                });
              }),
            Container(
              alignment: Alignment.centerLeft,
              margin: const EdgeInsets.only(top: 26.5, bottom: 16),
              width: 335,
              decoration: const BoxDecoration(
                color: Color(0xFFFBFBFD),
                shape: BoxShape.rectangle,
              ),
              child: const Text('Billing information',
                  style: TextStyle(
                    color: Color(0xFF000000),
                    fontWeight: FontWeight.w500,
                    fontFamily: "Gordita",
                    fontStyle: FontStyle.normal,
                    fontSize: 18.0,
                  )),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 35.5),
              width: 335,
              height: 134,
              decoration: const BoxDecoration(
                color: Color(0xFFFFFFFF),
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.all(Radius.circular(10.0)),
              ),
              child: Column(children: [
                Padding(
                  padding: const EdgeInsets.only(
                    top: 20.5,
                    left: 20,
                    right: 18,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Delivery address   :',
                          style: TextStyle(
                            color: const Color(0xFF000000).withOpacity(0.5),
                            fontWeight: FontWeight.w400,
                            fontFamily: "Gordita",
                            fontStyle: FontStyle.normal,
                            fontSize: 14.0,
                          )),
                      Text('\$$deliveryCharges',
                          style: const TextStyle(
                            color: Color(0xFF000000),
                            fontWeight: FontWeight.w500,
                            fontFamily: "Gordita",
                            fontStyle: FontStyle.normal,
                            fontSize: 16.0,
                          )),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    top: 10,
                    left: 20,
                    right: 18,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Subtotal          :',
                          style: TextStyle(
                            color: const Color(0xFF000000).withOpacity(0.5),
                            fontWeight: FontWeight.w400,
                            fontFamily: "Gordita",
                            fontStyle: FontStyle.normal,
                            fontSize: 14.0,
                          )),
                      Text('\$${widget.subtotal}',
                          style: const TextStyle(
                            color: Color(0xFF000000),
                            fontWeight: FontWeight.w500,
                            fontFamily: "Gordita",
                            fontStyle: FontStyle.normal,
                            fontSize: 16.0,
                          )),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 16),
                  width: 335,
                  height: 1,
                  decoration: BoxDecoration(
                    color: const Color(0xFF000000).withOpacity(0.05),
                    shape: BoxShape.rectangle,
                    borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    top: 8,
                    left: 20,
                    right: 18,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total            :',
                          style: TextStyle(
                            color: const Color(0xFF000000).withOpacity(0.5),
                            fontWeight: FontWeight.w400,
                            fontFamily: "Gordita",
                            fontStyle: FontStyle.normal,
                            fontSize: 14.0,
                          )),
                      Text('\$${widget.subtotal + deliveryCharges}',
                          style: const TextStyle(
                            color: Color(0xFF000000),
                            fontWeight: FontWeight.w500,
                            fontFamily: "Gordita",
                            fontStyle: FontStyle.normal,
                            fontSize: 16.0,
                          )),
                    ],
                  ),
                )
              ]),
            ),
            Container(
              alignment: Alignment.centerLeft,
              margin: const EdgeInsets.only(bottom: 24),
              width: 335,
              decoration: const BoxDecoration(
                color: Color(0xFFFBFBFD),
                shape: BoxShape.rectangle,
              ),
              child: const Text('Payment method',
                  style: TextStyle(
                    color: Color(0xFF000000),
                    fontWeight: FontWeight.w500,
                    fontFamily: "Gordita",
                    fontStyle: FontStyle.normal,
                    fontSize: 18.0,
                  )),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 32.68),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < payentMethods.length; i++)
                    PaymentGatewayCard(payentMethods[i],
                        isSelected: payentMethodBool[i], onStateChanged: (val) {
                      setState(() {
                        payentMethodBool = payentMethodBool.map((item) {
                          return false;
                        }).toList();
                        payentMethodBool[i] = true;
                      });
                    }),
                ],
              ),
            ),
            Container(
              height: 55,
              width: 253,
              decoration: BoxDecoration(
                color: payentMethodBool.contains(true)
                    ? const Color(0xFFF67952)
                    : const Color(0xFF000000).withOpacity(0.1),
                shape: BoxShape.rectangle,
                borderRadius: const BorderRadius.all(Radius.circular(123.0)),
              ),
              child: Row(children: [
                GestureDetector(
                  onHorizontalDragEnd: (details) {
                    if (payentMethodBool.contains(true)) {
                      Navigator.pushNamed(context, paymentRoute);
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.all(8.51),
                    width: 37.99,
                    height: 37.99,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFFFFFFF),
                    ),
                    child: Image.asset(
                      'assets/images/PaymentSwipe.png',
                      color: payentMethodBool.contains(true)
                          ? const Color(0xFFF67952)
                          : const Color(0xFF000000).withOpacity(0.1),
                      scale: 3,
                    ),
                  ),
                ),
                const Text('Swipe for Payment',
                    style: TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontWeight: FontWeight.w500,
                      fontFamily: "Gordita",
                      fontStyle: FontStyle.normal,
                      fontSize: 16.0,
                    )),
              ]),
            ),
          ],
        )),
      ),
    );
  }
}
