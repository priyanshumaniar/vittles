import "package:frontend_vittles/classes/payment_gateway_obj.dart";
import "package:flutter/material.dart";

class PaymentGatewayCard extends StatelessWidget {
  final PaymentGatewayObj item;
  final void Function(bool)? onStateChanged;
  final bool isSelected;

  const PaymentGatewayCard(this.item,
      {super.key, this.onStateChanged, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onStateChanged!(!isSelected);
      },
      child: Stack(
        children: [
          Container(
            margin: const EdgeInsets.all(10.96),
            width: 70.4,
            height: 55.81,
            decoration: const BoxDecoration(
              color: Color(0xFFFFFFFF),
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.all(Radius.circular(15.0)),
            ),
            child: Center(
                child: Image.asset(
              item.payImgLocation,
              scale: 3,
            )),
          ),
          if (isSelected)
            Padding(
              padding: const EdgeInsets.only(left: 62),
              child: Container(
                width: 19.74,
                height: 19.74,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF39CE8A),
                    border: Border.all(
                        width: 2,
                        color: const Color(0xFFFBFBFD),
                        style: BorderStyle.solid)),
                child: Image.asset(
                  'assets/images/PaymentTick.png',
                  scale: 3,
                ),
              )),
        ],
      ),
    );
  }
}
