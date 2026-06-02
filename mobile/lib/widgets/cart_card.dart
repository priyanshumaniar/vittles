import "package:frontend_vittles/classes/cart_obj.dart";
import "package:flutter/material.dart";

class CartCard extends StatelessWidget {
  final CartObj item;
  final void Function()? onIncrement;
  final void Function()? onDecrement;

  const CartCard(this.item, {super.key, this.onIncrement, this.onDecrement});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      width: 333,
      height: 92,
      decoration: const BoxDecoration(
        color: Color(0xFFFFFFFF),
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.all(Radius.circular(10.0)),
      ),
      child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              margin: const EdgeInsets.only(left: 14),
              width: 84,
              height: 73,
              decoration: BoxDecoration(
                color: const Color(0xFF000000).withOpacity(0.1),
                shape: BoxShape.rectangle,
                borderRadius: const BorderRadius.all(Radius.circular(15.0)),
              ),
              child: Center(child: Image.asset(item.objImageSrc)),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 17.5),
                  child: Text(
                    item.objName,
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      color: const Color(0xFF000000).withOpacity(0.5),
                      fontWeight: FontWeight.w400,
                      fontFamily: "Gordita",
                      fontStyle: FontStyle.normal,
                      fontSize: 14.0,
                    ),
                  ),
                ),
                Text('\$${item.objPrice}',
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      color: Color(0xFF000000),
                      fontWeight: FontWeight.w500,
                      fontFamily: "Gordita",
                      fontStyle: FontStyle.normal,
                      fontSize: 18.0,
                    )),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 21.48,
                  width: 26,
                  margin: const EdgeInsets.all(10.76),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF67952).withOpacity(0.15),
                    shape: BoxShape.rectangle,
                    borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                  ),
                  child: Center(
                      child: GestureDetector(
                          onTap: onIncrement,
                          child: const Icon(Icons.add_rounded,
                              size: 14, color: Color(0xFFF67952)))),
                ),
                Text('${item.objQty}',
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: Color(0xFF000000),
                      fontWeight: FontWeight.w400,
                      fontFamily: "Gordita",
                      fontStyle: FontStyle.normal,
                      fontSize: 14.0,
                    )),
                Container(
                  height: 21.48,
                  width: 26,
                  margin: const EdgeInsets.all(10.76),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF67952).withOpacity(0.15),
                    shape: BoxShape.rectangle,
                    borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                  ),
                  child: Center(
                      child: GestureDetector(
                          onTap: onDecrement,
                          child: const Icon(Icons.remove_rounded,
                              size: 14, color: Color(0xFFF67952)))),
                ),
              ],
            )
          ]),
    );
  }
}
