import 'package:flutter/material.dart';

class MyOrderChip extends StatelessWidget {
  final String imageAddress;
  final String itemName;
  final String itemdate;
  final String itemPrice;
  const MyOrderChip({
    super.key,
    required this.imageAddress,
    required this.itemName,
    required this.itemdate,
    required this.itemPrice,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 74.0,
      width: 335.0,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(15.0)),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 6.5, bottom: 6.5, top: 6.5),
            child: Container(
                height: 60,
                width: 69,
                decoration: BoxDecoration(
                  color: const Color(0xFF8E8F86).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(15.0),
                ),
                child: Image.asset(
                  imageAddress,
                  scale: 3,
                )),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 18, top: 15),
                child: Text(
                  itemName,
                  style: const TextStyle(
                      color: Colors.black,
                      fontFamily: "Gordita",
                      fontWeight: FontWeight.w400,
                      fontSize: 14.0,
                      fontStyle: FontStyle.normal),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 18,
                  top: 8,
                ),
                child: Text(
                  itemPrice,
                  style: const TextStyle(
                    color: Colors.black,
                    fontFamily: "Gordita",
                    fontWeight: FontWeight.w500,
                    fontSize: 16.0,
                    fontStyle: FontStyle.normal,
                  ),
                ),
              ),
            ],
          ),
          const Expanded(child: SizedBox.shrink()),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              itemdate,
              style: const TextStyle(
                  color: Color(0xFF000000),
                  fontFamily: "Gordita",
                  fontWeight: FontWeight.w400,
                  fontSize: 14.0,
                  fontStyle: FontStyle.normal),
            ),
          ),
        ],
      ),
    );
  }
}
