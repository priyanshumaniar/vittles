import "package:frontend_vittles/classes/address_obj.dart";
import "package:flutter/material.dart";

class AddressCard extends StatelessWidget {
  final AddressObj item;
  final void Function(bool)? onStateChanged;
  final bool isSelected;

  const AddressCard(this.item,
      {super.key, this.onStateChanged, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onStateChanged!(!isSelected);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10.5),
        width: 333,
        height: 92,
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.white
              : Colors.transparent,
          shape: BoxShape.rectangle,
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          border: Border.all(
              width: 1,
              style: BorderStyle.solid,
              color: isSelected
                  ? Colors.transparent
                  : const Color(0xFF000000).withOpacity(0.05)),
        ),
        child: Row(children: [
          Padding(
            padding: const EdgeInsets.all(11),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.transparent,
                border: Border.all(
                    width: 1,
                    style: BorderStyle.solid,
                    color: isSelected
                        ? Colors.transparent
                        : const Color(0xFF000000).withOpacity(0.05)),
              ),
              child: isSelected
                  ? Image.asset('assets/images/AddressTick.png')
                  : null,
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.addTitle,
                  style: TextStyle(
                    color: const Color(0xFF000000),
                    fontWeight: FontWeight.w400,
                    fontFamily: isSelected ? "Gilroy-Medium" : "Gordita",
                    fontStyle: FontStyle.normal,
                    fontSize: 16.0,
                  )),
              Padding(
                padding: const EdgeInsets.only(top: 3, bottom: 3),
                child: Text(item.addContact,
                    style: TextStyle(
                      color: const Color(0xFF000000).withOpacity(0.5),
                      fontWeight: FontWeight.w400,
                      fontFamily: "Gordita",
                      fontStyle: FontStyle.normal,
                      fontSize: 12.0,
                    )),
              ),
              Row(children: [
                Text(item.addCityCode,
                    style: TextStyle(
                      color: const Color(0xFF000000).withOpacity(0.5),
                      fontWeight: FontWeight.w400,
                      fontFamily: "Gordita",
                      fontStyle: FontStyle.normal,
                      fontSize: 12.0,
                    )),
                Text(item.addCity,
                    style: TextStyle(
                      color: const Color(0xFF000000).withOpacity(0.5),
                      fontWeight: FontWeight.w400,
                      fontFamily: "Gordita",
                      fontStyle: FontStyle.normal,
                      fontSize: 12.0,
                    )),
              ]),
            ],
          ),
        ]),
      ),
    );
  }
}
