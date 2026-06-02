import 'package:flutter/material.dart';
import '../widgets/aju_baju_navigation_bar.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFFFBFBFD),
      appBar: AppBar(
        iconTheme: const IconThemeData(
            color: Colors.black, //change your color here
          ),
        title: const Text('Profile',
            style: TextStyle(
                color: Color(0xFF000000),
                fontFamily: "Gordita",
                fontWeight: FontWeight.w500,
                fontSize: 20.0,
                fontStyle: FontStyle.normal)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: const [
          Icon(
            Icons.more_vert_rounded,
            color: Colors.black,
          )
        ],
      ),
      body: SingleChildScrollView(
          child: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                alignment: Alignment.topCenter,
                fit: BoxFit.fitWidth,
                image: AssetImage(
                  "assets/images/profilebg.png",
                ))),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(top: 65),
                child: Container(
                    width: 135.0,
                    height: 135.0,
                    decoration: const BoxDecoration(
                        color: Color(0xFFC4C4C4), shape: BoxShape.circle)),
              ),
              const Padding(
                padding: EdgeInsets.only(top: 22),
                child: Text('UserName',
                    style: TextStyle(
                        color: Color(0xFF000000),
                        fontFamily: "Gordita",
                        fontWeight: FontWeight.w500,
                        fontSize: 24.0,
                        fontStyle: FontStyle.normal)),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text('Email@gmail.com',
                    style: TextStyle(
                        color: const Color(0xFF000000).withOpacity(0.5),
                        fontFamily: "Gordita",
                        fontWeight: FontWeight.w400,
                        fontSize: 16.0,
                        fontStyle: FontStyle.normal)),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 25.5, right: 20, left: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 106,
                      height: 117,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10.0)),
                        color: Colors.white,
                      ),
                      child: Column(
                        children: [
                          Container(
                              height: 45.0,
                              width: 45.0,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100.0),
                                  color: const Color(0xFFFFC107)
                                      .withOpacity(0.07)),
                              child: Image.asset(
                                "assets/images/Bag.png",
                                scale: 3,
                              )),
                          Text('Progress Order',
                              style: TextStyle(
                                  color:
                                      const Color(0xFF000000).withOpacity(0.5),
                                  fontFamily: "Gordita",
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12.0,
                                  fontStyle: FontStyle.normal)),
                          const Text('10+',
                              style: TextStyle(
                                  color: Color(0xFF000000),
                                  fontFamily: "Gordita",
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.0,
                                  fontStyle: FontStyle.normal)),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 9.0, right: 9.0),
                      child: Container(
                        width: 106,
                        height: 117,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10.0)),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Container(
                                height: 45.0,
                                width: 45.0,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100.0),
                                    color: const Color(0xFF0EA2F6)
                                        .withOpacity(0.07)),
                                child: Image.asset(
                                  "assets/images/Ticket.png",
                                  scale: 3,
                                )),
                            Text(
                              'Promocodes',
                              style: TextStyle(
                                  color:
                                      const Color(0xFF000000).withOpacity(0.5),
                                  fontFamily: "Gordita",
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12.0,
                                  fontStyle: FontStyle.normal),
                            ),
                            const Text('5',
                                style: TextStyle(
                                    color: Color(0xFF000000),
                                    fontFamily: "Gordita",
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.0,
                                    fontStyle: FontStyle.normal)),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      width: 106,
                      height: 117,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10.0)),
                        color: Colors.white,
                      ),
                      child: Column(
                        children: [
                          Container(
                              height: 45.0,
                              width: 45.0,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100.0),
                                  color: const Color(0xFFF67952)
                                      .withOpacity(0.07)),
                              child: Image.asset(
                                "assets/images/star.png",
                                scale: 3,
                              )),
                          Text('Reviews',
                              style: TextStyle(
                                  color:
                                      const Color(0xFF000000).withOpacity(0.5),
                                  fontFamily: "Gordita",
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12.0,
                                  fontStyle: FontStyle.normal)),
                          const Text(
                            '4.5 K',
                            style: TextStyle(
                                color: Color(0xFF000000),
                                fontFamily: "Gordita",
                                fontWeight: FontWeight.w500,
                                fontSize: 12.0,
                                fontStyle: FontStyle.normal),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 49),
                child: TextButton(
                    onPressed: () {},
                    child: const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Personal Information',

                          style: TextStyle(
                              color: Color(0xFF000000),
                              fontFamily: "Gordita",
                              fontWeight: FontWeight.w500,
                              fontSize: 18.0,
                              fontStyle: FontStyle.normal)),
                    )),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 15),
                child: Container(
                  height: 195.0,
                  width: 334.0,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10.0)),
                      color: Colors.amberAccent),
                  child: Column(
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 13, left: 11, right: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Name:',
                                style: TextStyle(
                                    color: const Color(0xFF000000)
                                        .withOpacity(0.5),
                                    fontFamily: "Gordita",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12.0,
                                    fontStyle: FontStyle.normal)),
                            const Text(
                              'Username',
                              style: TextStyle(
                                  color: Color(0xFF000000),
                                  fontFamily: "Gordita",
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.0,
                                  fontStyle: FontStyle.normal),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 13, left: 11, right: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Email:',
                                style: TextStyle(
                                    color: const Color(0xFF000000)
                                        .withOpacity(0.5),
                                    fontFamily: "Gordita",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12.0,
                                    fontStyle: FontStyle.normal)),
                            const Text(
                              'Email@gmail.com',
                              style: TextStyle(
                                  color: Color(0xFF000000),
                                  fontFamily: "Gordita",
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.0,
                                  fontStyle: FontStyle.normal),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 13, left: 11, right: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Location:',
                                style: TextStyle(
                                    color: const Color(0xFF000000)
                                        .withOpacity(0.5),
                                    fontFamily: "Gordita",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12.0,
                                    fontStyle: FontStyle.normal)),
                            const Text(
                              'Amravati',
                              style: TextStyle(
                                  color: Color(0xFF000000),
                                  fontFamily: "Gordita",
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.0,
                                  fontStyle: FontStyle.normal),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 13, left: 11, right: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Zip Code:',
                                style: TextStyle(
                                    color: const Color(0xFF000000)
                                        .withOpacity(0.5),
                                    fontFamily: "Gordita",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12.0,
                                    fontStyle: FontStyle.normal)),
                            const Text(
                              '400567',
                              style: TextStyle(
                                  color: Color(0xFF000000),
                                  fontFamily: "Gordita",
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.0,
                                  fontStyle: FontStyle.normal),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 13, left: 11, right: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Phone Number:',
                                style: TextStyle(
                                    color: const Color(0xFF000000)
                                        .withOpacity(0.5),
                                    fontFamily: "Gordita",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12.0,
                                    fontStyle: FontStyle.normal)),
                            const Text(
                              '(+91)978645289',
                              style: TextStyle(
                                  color: Color(0xFF000000),
                                  fontFamily: "Gordita",
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.0,
                                  fontStyle: FontStyle.normal),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ]),
      )),
      bottomNavigationBar: const AjuBajuNavigation(),

    );
  }
}
