import 'package:frontend_vittles/utils/route_constants.dart';
import 'package:frontend_vittles/widgets/cart_card.dart';
import 'package:flutter/material.dart';

import 'package:frontend_vittles/screens/checkout_screen.dart';
import 'package:frontend_vittles/test_data/my_address.dart';

import '../classes/cart_obj.dart';

class MyCartArgs {
  final List<CartObj> myCart;
  const MyCartArgs(this.myCart);
}

class MyCart extends StatefulWidget {
  final List<CartObj> myCart;
  const MyCart(this.myCart, {super.key});

  @override
  State<MyCart> createState() => _MyCartState();
}

class _MyCartState extends State<MyCart> {
  int subtotal = 0;
  int calculateSubtotal() {
    subtotal = 0;
    for (var item in localCart) {
      subtotal += item.objPrice * item.objQty;
    }
    return subtotal;
  }

  List<CartObj> localCart = [];

  @override
  void initState() {
    localCart = widget.myCart;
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
        title: const Text("My Cart",
            style: TextStyle(
              color: Color(0xFF000000),
              fontWeight: FontWeight.w500,
              fontFamily: "Gordita",
              fontSize: 20.0,
            )),
        centerTitle: true,
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: const EdgeInsets.all(41.0),
          child: SingleChildScrollView(
              child: Column(
            children: [
              for (var item in localCart)
                CartCard(
                  item,
                  onIncrement: () {
                    setState(() {
                      item.objQty++;
                    });
                  },
                  onDecrement: () {
                    if (item.objQty > 1) {
                      setState(() {
                        item.objQty--;
                      });
                    } else {
                      setState(() {
                        localCart.remove(item);
                      });
                    }
                  },
                ),
            ],
          )),
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: 135,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            margin: const EdgeInsets.only(bottom: 13),
            width: 333,
            height: 50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Subtotal :',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: Color(0xFF000000),
                    fontWeight: FontWeight.w400,
                    fontFamily: "Gordita",
                    fontStyle: FontStyle.normal,
                    fontSize: 14.0,
                  ),
                ),
                Text('\$${calculateSubtotal()}',
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: Color(0xFF000000),
                      fontWeight: FontWeight.w500,
                      fontFamily: "Gordita",
                      fontStyle: FontStyle.normal,
                      fontSize: 18.0,
                    )),
              ],
            ),
          ),
          Container(
            height: 55,
            width: 253,
            decoration: const BoxDecoration(
              color: Color(0xFFF67952),
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.all(Radius.circular(155.0)),
            ),
            child: TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, checkoutRoute,
                      arguments: CheckoutArgs(myAddress, subtotal: subtotal));
                },
                child: const Text('Checkout',
                    style: TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontWeight: FontWeight.w500,
                      fontFamily: "Gordita",
                      fontStyle: FontStyle.normal,
                      fontSize: 16.0,
                    ))),
          ),
        ]),
      ),
    );
  }
}
