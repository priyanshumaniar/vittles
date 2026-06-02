import 'package:frontend_vittles/widgets/item_card.dart';
import 'package:frontend_vittles/widgets/aju_baju_filters.dart';
import 'package:flutter/material.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFFFBFBFD),
      appBar: AppBar(
        leading: Image.asset(
          'assets/images/3line.png',
          scale: 3,
        ),
        title: const Text('15/2 New Texas',
            style: TextStyle(
                color: Color(0xFF000000),
                fontFamily: "Gordita",
                fontWeight: FontWeight.w400,
                fontSize: 14.0,
                fontStyle: FontStyle.normal)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Container(
            height: 38,
            width: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5.0),
            ),
            child: Image.asset(
              'assets/images/Notification.png',
              scale: 3,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: 335.0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 113),
                  child: TextFormField(
                    decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.black.withOpacity(0.5),
                        ),
                        hintText: "Search Items",
                        suffixIcon: const Padding(
                          padding: EdgeInsets.only(right: 9,top: 6, bottom: 6),
                          child: AjuBajuFilter(),
                        ),
                      ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 22),
                  child: Row(
                    children: [
                      Text(
                        'Recent Searches',
                        style: TextStyle(
                            color: Color(0xFF000000),
                            fontFamily: "Gordita",
                            fontWeight: FontWeight.w500,
                            fontSize: 16.0,
                            fontStyle: FontStyle.normal),
                      ),
                      Expanded(child: SizedBox.shrink()),
                      Icon(Icons.arrow_forward_ios),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 24),
                  child: Text(
                    'Search results showing for" "',
                    style: TextStyle(
                        color: Color(0xFF000000),
                        fontFamily: "Gordita",
                        fontWeight: FontWeight.w400,
                        fontSize: 20.0,
                        fontStyle: FontStyle.normal),
                  ),
                ),
                GridView.count(
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 18,
                  shrinkWrap: true,
                  childAspectRatio: 154 / 190,
                  crossAxisCount: 2,
                  children: const [
                    ItemCard(
                        imageAddress: 'assets/images/Shirt1.png',
                        itemName: 'X Large',
                        itemPrice: 1),
                    ItemCard(
                        imageAddress: 'assets/images/Shirt1.png',
                        itemName: 'X Large',
                        itemPrice: 1),
                    ItemCard(
                        imageAddress: 'assets/images/Shirt1.png',
                        itemName: 'X Large',
                        itemPrice: 1),
                    ItemCard(
                        imageAddress: 'assets/images/Shirt1.png',
                        itemName: 'X Large',
                        itemPrice: 1),
                    ItemCard(
                        imageAddress: 'assets/images/Shirt1.png',
                        itemName: 'X Large',
                        itemPrice: 1),
                    ItemCard(
                        imageAddress: 'assets/images/Shirt1.png',
                        itemName: 'X Large',
                        itemPrice: 1),
                    ItemCard(
                        imageAddress: 'assets/images/Shirt1.png',
                        itemName: 'X Large',
                        itemPrice: 1),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
