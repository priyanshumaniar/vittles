import 'package:frontend_vittles/utils/route_constants.dart';
import 'package:flutter/material.dart';

class ItemCard extends StatelessWidget {
  final String imageAddress;
  final String itemName;
  final int itemPrice;

  const ItemCard({
    super.key,
    required this.imageAddress,
    required this.itemName,
    required this.itemPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190.0,
      width: 154.0,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(15.0)),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: GestureDetector(
              onTap: () {Navigator.pushNamed(context, productDetailsRoute);},
              child: Container(
                  height: 133,
                  width: 142,
                  decoration: BoxDecoration(
                    color: const Color(0xFF8E8F86).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  child: Image.asset(
                    imageAddress,
                    height: 126.0,
                  )),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 7),
            child: Text(
              itemName,
              style: const TextStyle(
                  color: Colors.black,
                  fontFamily: "Gordita",
                  fontWeight: FontWeight.w400,
                  fontSize: 12.0,
                  fontStyle: FontStyle.normal),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 7),
            child: Text(
              '\$$itemPrice',
              style: const TextStyle(
                  color: Colors.black,
                  fontFamily: "Gordita",
                  fontWeight: FontWeight.w500,
                  fontSize: 12.0,
                  fontStyle: FontStyle.normal),
            ),
          ),
        ],
      ),
    );
  }
}
