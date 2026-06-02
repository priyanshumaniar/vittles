// ignore_for_file: file_names

import "package:flutter/material.dart";

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xffFBFBFD),
        elevation: 0,
        iconTheme: const IconThemeData(
          color: Colors.black, //change your color here
        ),
        centerTitle: true,
        title: const Text(
          "Settings",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: SizedBox(
            width: 335,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 36,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 17.0),
                      width: 43,
                      height: 42,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF67952).withOpacity(0.07),
                        shape: BoxShape.rectangle,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10.0)),
                      ),
                      child: Image.asset('assets/images/Notification.png',
                          scale: 3),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(right: 143.0),
                      child: Text(
                        'Notification',
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const Switch(
                        value: true,
                        onChanged: null,
                        activeColor: Colors.orange),
                  ],
                ),
                const SizedBox(
                  height: 25,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 17.0),
                      width: 43,
                      height: 42,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF67952).withOpacity(0.07),
                        shape: BoxShape.rectangle,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10.0)),
                      ),
                      child: Image.asset('assets/images/Update.png', scale: 3),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(right: 142),
                      child: Text(
                        'Autoupdate',
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const Switch(
                        value: true,
                        onChanged: null,
                        activeColor: Colors.orange),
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
