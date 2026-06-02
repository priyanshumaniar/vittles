import 'package:frontend_vittles/utils/route_constants.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

//returns drawer so call this by
//drawer: const AjuBajuMenu(),

class AjuBajuMenu extends StatefulWidget {
  final GlobalKey<ScaffoldState> drawerKey;
  const AjuBajuMenu({super.key, required this.drawerKey});

  @override
  State<AjuBajuMenu> createState() => _AjuBajuMenuState();
}

class _AjuBajuMenuState extends State<AjuBajuMenu> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        // padding: EdgeInsets.zero,
        children: [
          SizedBox(
            height: 136,
            child: Row(
              children: [
                const SizedBox(
                  width: 15,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, profileRoute);
                  },
                  child: Container(
                      width: 71.0,
                      height: 71.0,
                      decoration: const BoxDecoration(
                          color: Color(0xFFC4C4C4), shape: BoxShape.circle)),
                ),
                const SizedBox(
                  width: 19,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('User Name',
                        style: TextStyle(
                            color: Color(0xFF000000),
                            fontFamily: "Gordita",
                            fontWeight: FontWeight.w500,
                            fontSize: 18.0,
                            fontStyle: FontStyle.normal)),
                    Text('Subtitle',
                        style: TextStyle(
                            color: const Color(0xFF000000).withOpacity(0.5),
                            fontFamily: "TT Commons",
                            fontWeight: FontWeight.w400,
                            fontSize: 14.0,
                            fontStyle: FontStyle.normal)),
                  ],
                )
              ],
            ),
          ),
          ListTile(
            title: Container(
              width: 197.83,
              height: 41.93,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                topRight: Radius.circular(22.6717),
                bottomRight: Radius.circular(22.6717),
              )),
              child: Row(
                children: [
                  Container(
                    width: 43,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF67952).withOpacity(0.1),
                      shape: BoxShape.rectangle,
                      borderRadius:
                          const BorderRadius.all(Radius.circular(5.0)),
                    ),
                    child: Image.asset('assets/images/MenuHeart.png', //image
                        scale: 3),
                  ),
                  const SizedBox(
                    width: 16,
                  ),
                  const Text('My favourites', //name
                      style: TextStyle(
                        color: Color(0xFF000000),
                        fontWeight: FontWeight.w400,
                        fontFamily: "Gordita",
                        fontStyle: FontStyle.normal,
                        fontSize: 14.0,
                      ))
                ],
              ),
            ),
            onTap: () {
              Navigator.pushNamed(context, favouriteRoute);
            },
          ),
          ListTile(
            title: Container(
              width: 197.83,
              height: 41.93,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                topRight: Radius.circular(22.6717),
                bottomRight: Radius.circular(22.6717),
              )),
              child: Row(
                children: [
                  Container(
                    width: 43,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF67952).withOpacity(0.1),
                      shape: BoxShape.rectangle,
                      borderRadius:
                          const BorderRadius.all(Radius.circular(5.0)),
                    ),
                    child: Image.asset('assets/images/MenuWallet.png', //image
                        scale: 3),
                  ),
                  const SizedBox(
                    width: 16,
                  ),
                  const Text('Wallets', //name
                      style: TextStyle(
                        color: Color(0xFF000000),
                        fontWeight: FontWeight.w400,
                        fontFamily: "Gordita",
                        fontStyle: FontStyle.normal,
                        fontSize: 14.0,
                      ))
                ],
              ),
            ),
            onTap: () {
              Navigator.pushNamed(context, walletsRoute);
            },
          ),
          ListTile(
            title: Container(
              width: 197.83,
              height: 41.93,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                topRight: Radius.circular(22.6717),
                bottomRight: Radius.circular(22.6717),
              )),
              child: Row(
                children: [
                  Container(
                    width: 43,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF67952).withOpacity(0.1),
                      shape: BoxShape.rectangle,
                      borderRadius:
                          const BorderRadius.all(Radius.circular(5.0)),
                    ),
                    child: Image.asset('assets/images/MenuBag.png', //image
                        scale: 3),
                  ),
                  const SizedBox(
                    width: 16,
                  ),
                  const Text('My orders', //name
                      style: TextStyle(
                        color: Color(0xFF000000),
                        fontWeight: FontWeight.w400,
                        fontFamily: "Gordita",
                        fontStyle: FontStyle.normal,
                        fontSize: 14.0,
                      ))
                ],
              ),
            ),
            onTap: () {
              Navigator.pushNamed(context, myOrdersRoute);
            },
          ),
          ListTile(
            title: Container(
              width: 197.83,
              height: 41.93,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                topRight: Radius.circular(22.6717),
                bottomRight: Radius.circular(22.6717),
              )),
              child: Row(
                children: [
                  Container(
                    width: 43,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF67952).withOpacity(0.1),
                      shape: BoxShape.rectangle,
                      borderRadius:
                          const BorderRadius.all(Radius.circular(5.0)),
                    ),
                    child: Image.asset('assets/images/MenuAboutUs.png', //image
                        scale: 3),
                  ),
                  const SizedBox(
                    width: 16,
                  ),
                  const Text('About us', //name
                      style: TextStyle(
                        color: Color(0xFF000000),
                        fontWeight: FontWeight.w400,
                        fontFamily: "Gordita",
                        fontStyle: FontStyle.normal,
                        fontSize: 14.0,
                      ))
                ],
              ),
            ),
            onTap: () {
              Navigator.pushNamed(context, 'aboutUsRoute');
            },
          ),
          ListTile(
            title: Container(
              width: 197.83,
              height: 41.93,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                topRight: Radius.circular(22.6717),
                bottomRight: Radius.circular(22.6717),
              )),
              child: Row(
                children: [
                  Container(
                    width: 43,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF67952).withOpacity(0.1),
                      shape: BoxShape.rectangle,
                      borderRadius:
                          const BorderRadius.all(Radius.circular(5.0)),
                    ),
                    child: Image.asset('assets/images/MenuLock.png', //image
                        scale: 3),
                  ),
                  const SizedBox(
                    width: 16,
                  ),
                  const Text('Privacy Policy', //name
                      style: TextStyle(
                        color: Color(0xFF000000),
                        fontWeight: FontWeight.w400,
                        fontFamily: "Gordita",
                        fontStyle: FontStyle.normal,
                        fontSize: 14.0,
                      ))
                ],
              ),
            ),
            onTap: () {
              Navigator.pushNamed(context, 'privacyPolicyRoute');
            },
          ),
          ListTile(
            title: Container(
              width: 197.83,
              height: 41.93,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                topRight: Radius.circular(22.6717),
                bottomRight: Radius.circular(22.6717),
              )),
              child: Row(
                children: [
                  Container(
                    width: 43,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF67952).withOpacity(0.1),
                      shape: BoxShape.rectangle,
                      borderRadius:
                          const BorderRadius.all(Radius.circular(5.0)),
                    ),
                    child: Image.asset('assets/images/MenuSetting.png', //image
                        scale: 3),
                  ),
                  const SizedBox(
                    width: 16,
                  ),
                  const Text('Settings', //name
                      style: TextStyle(
                        color: Color(0xFF000000),
                        fontWeight: FontWeight.w400,
                        fontFamily: "Gordita",
                        fontStyle: FontStyle.normal,
                        fontSize: 14.0,
                      ))
                ],
              ),
            ),
            onTap: () {
              Navigator.pushNamed(context, settingsRoute);
            },
          ),
          const ListTile(
            title: SizedBox(),
          ),
          ListTile(
            title: Container(
              width: 197.83,
              height: 41.93,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                topRight: Radius.circular(22.6717),
                bottomRight: Radius.circular(22.6717),
              )),
              child: Row(
                children: [
                  Container(
                    width: 43,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF67952).withOpacity(0.1),
                      shape: BoxShape.rectangle,
                      borderRadius:
                          const BorderRadius.all(Radius.circular(5.0)),
                    ),
                    child: Image.asset('assets/images/MenuLogout.png', //image
                        scale: 3),
                  ),
                  const SizedBox(
                    width: 16,
                  ),
                  const Text('Logout', //name
                      style: TextStyle(
                        color: Color(0xFF000000),
                        fontWeight: FontWeight.w400,
                        fontFamily: "Gordita",
                        fontStyle: FontStyle.normal,
                        fontSize: 14.0,
                      ))
                ],
              ),
            ),
            onTap: () {
              // FirebaseAuth.instance.signOut();
              Navigator.pushNamed(context, loginRoute);
            },
          ),
          const SizedBox(
            height: 64,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Image.asset('assets/images/Logo.png'),
          )
        ],
      ),
    );
  }
}
