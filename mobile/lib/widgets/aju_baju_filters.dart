import 'package:flutter/material.dart';
import "package:frontend_vittles/widgets/aju_baju_button.dart";

class AjuBajuFilter extends StatefulWidget {
  const AjuBajuFilter({super.key});

  @override
  State<AjuBajuFilter> createState() => _AjuBajuFilterState();
}

class _AjuBajuFilterState extends State<AjuBajuFilter> {
  RangeValues priceRangeVal = const RangeValues(0, 500);
  RangeValues distanceRangeVal = const RangeValues(0, 500);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
          width: 47,
          height: 43,
          decoration: const BoxDecoration(
              color: Color(0xFFF67952),
              borderRadius: BorderRadius.all(Radius.circular(10))),
          child: Image.asset('assets/images/Filter.png')),
      onTap: () {
        showModalBottomSheet(
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30.0),
              topRight: Radius.circular(30.0),
            ),
          ),
          context: context,
          builder: (BuildContext context) {
//--------------------------------------------------------------------
            return StatefulBuilder(builder: (context, localSetState) {
              return SizedBox(
                height: 1500,
                child: SingleChildScrollView(
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Container(
                      padding:
                          const EdgeInsets.only(left: 19, right: 19, top: 29),
                      width: 373,
                      child: Column(
                        children: [
                          Row(
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Clear',
                                    style: TextStyle(
                                      color: Color(0xFF000000),
                                      fontWeight: FontWeight.w400,
                                      fontFamily: "Gordita",
                                      fontStyle: FontStyle.normal,
                                      fontSize: 14.0,
                                    )),
                              ),
                              const Padding(
                                padding: EdgeInsets.only(left: 86, right: 112),
                                child: Text('Filters',
                                    style: TextStyle(
                                      color: Color(0xFF000000),
                                      fontWeight: FontWeight.w500,
                                      fontFamily: "Gordita",
                                      fontStyle: FontStyle.normal,
                                      fontSize: 18.0,
                                    )),
                              ),
                              Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color:
                                        const Color(0xFF767680).withOpacity(0.12),
                                  ),
                                  child: Center(
                                    child: GestureDetector(
                                        onTap: () => Navigator.pop(context),
                                        child: const Icon(
                                          Icons.close,
                                          size: 15,
                                        )),
                                  ))
                            ],
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 22, bottom: 22),
                            width: 335,
                            height: 1,
                            color: const Color(0xFF000000).withOpacity(0.05),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(bottom: 20),
                            child: Text('Category',
                                style: TextStyle(
                                  color: Color(0xFF000000),
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Gordita",
                                  fontStyle: FontStyle.normal,
                                  fontSize: 18.0,
                                )),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 40),
                            child: Row(
                              children: [
                                Container(
                                  width: 92.72,
                                  height: 46,
                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(5))),
                                  child: const Center(
                                    child: Text(
                                      'New Arrival',
                                      style: TextStyle(
                                        color: Color(0xFF000000),
                                        fontWeight: FontWeight.w500,
                                        fontFamily: "Gordita",
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 8.4),
                                  width: 99.7,
                                  height: 46,
                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(5))),
                                  child: const Center(
                                    child: Text(
                                      'Top Trending',
                                      style: TextStyle(
                                        color: Color(0xFF000000),
                                        fontWeight: FontWeight.w500,
                                        fontFamily: "Gordita",
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 125.63,
                                  height: 46,
                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(5))),
                                  child: const Center(
                                    child: Text(
                                      'Featured Products',
                                      style: TextStyle(
                                        color: Color(0xFF000000),
                                        fontWeight: FontWeight.w500,
                                        fontFamily: "Gordita",
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(bottom: 20),
                            child: Text('Pricing',
                                style: TextStyle(
                                  color: Color(0xFF000000),
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Gordita",
                                  fontStyle: FontStyle.normal,
                                  fontSize: 18.0,
                                )),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 40),
                            child: RangeSlider(
                              activeColor: const Color(0xFFF67952),
                              inactiveColor:
                                  const Color(0xFF000000).withOpacity(0.3),
                              values: priceRangeVal,
                              max: 500,
                              divisions: 25,
                              labels: RangeLabels(
                                '\$ ${priceRangeVal.start.round()}',
                                '\$ ${priceRangeVal.end.round()}',
                              ),
                              onChanged: (RangeValues values) {
                                localSetState(() {
                                  priceRangeVal = values;
                                });
                              },
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(bottom: 20),
                            child: Text('Distance',
                                style: TextStyle(
                                  color: Color(0xFF000000),
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Gordita",
                                  fontStyle: FontStyle.normal,
                                  fontSize: 18.0,
                                )),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 40),
                            child: RangeSlider(
                              activeColor: const Color(0xFFF67952),
                              inactiveColor:
                                  const Color(0xFF000000).withOpacity(0.3),
                              values: distanceRangeVal,
                              max: 500,
                              divisions: 25,
                              labels: RangeLabels(
                                '${distanceRangeVal.start} km',
                                '${distanceRangeVal.end} km',
                              ),
                              onChanged: (RangeValues values) {
                                localSetState(() {
                                  distanceRangeVal = values;
                                });
                              },
                            ),
                          ),
                          AjuBajuButton(
                            buttonName: 'Apply Filter',
                            onTap: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            });
//--------------------------------------------------------------------
          },
        );
      },
    );
  }
}
