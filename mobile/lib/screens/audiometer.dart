// import 'package:flutter/material.dart';
// import 'package:draw_graph/draw_graph.dart';
// import 'package:draw_graph/models/feature.dart';

// class AudiometerScreen extends StatefulWidget {
//   const AudiometerScreen({super.key});

//   @override
//   // ignore: library_private_types_in_public_api
//   _AudiometerScreenState createState() => _AudiometerScreenState();
// }

// class _AudiometerScreenState extends State<AudiometerScreen> {
//   double currentVolume = 60;
//   int currentFrequencyIndex = 1;

//   var statementOfTest = 'Left Ear Test';

//   var currentButtonText_1 = 'Start Test';
//   var currentButtonText_2 = 'Pause';

//   bool testState1 = false;
//   bool testState2 = true;

//   List<double> leftEar = [0];
//   List<double> rightEar = [0];

//   List<double> frequencyValues = [0, 125, 250, 500, 1000, 2000, 4000, 8000];

//   void resetSequence() {
//     currentVolume = 60;
//     currentFrequencyIndex = 1;

//     statementOfTest = 'Left Ear Test'; 

//     currentButtonText_1 = 'Start Test';
//     currentButtonText_2 = 'Pause';

//     testState1 = false;
//     testState2 = true;

//     leftEar.clear();
//     rightEar.clear();

//     leftEar.add(0);
//     rightEar.add(0);
//   }

//   void changeStatement() {
//     setState(() {
//       statementOfTest = 'Right Ear Test';
//     });
//   }

//   void changeButton_1(var newButtonText) {
//     setState(() {
//       currentButtonText_1 = newButtonText;
//       if (testState1 == true) {
//         testState1 = false;
//         resetSequence();
//       } else {
//         testState1 = true;
//       }
//     });
//   }

//   void changeButton_2(var newButtonText) {
//     setState(() {
//       currentButtonText_2 = newButtonText;
//       if (testState2 == true) {
//         testState2 = false;
//       } else {
//         testState2 = true;
//       }
//     });
//   }

// //----------------------
//   void changeFrequency(int newFrequencyIndex) {
//     setState(() {
//       currentFrequencyIndex = newFrequencyIndex;
//     });
//   }

//   void changeVolume(double newVolume) {
//     setState(() {
//       currentVolume = newVolume;
//     });
//   }

// //----------------------
//   void minusVolume() {
//     setState(() {
//       if (currentVolume > 0) {
//         currentVolume -= 5;
//       }
//     });
//   }

//   void plusVolume() {
//     setState(() {
//       if (currentVolume < 80) {
//         currentVolume += 5;
//       }
//     });
//   }

//   //----------------------
//   void minusFrequency() {
//     setState(() {
//       if (currentFrequencyIndex > 0) {
//         currentFrequencyIndex -= 1;
//       }
//     });
//   }

//   void plusFrequency() {
//     setState(() {
//       if (currentFrequencyIndex < 7) {
//         currentFrequencyIndex += 1;
//       }
//     });
//   }

//   late List<Feature> features;
//   @override
//   void initState() {
//     features = [
//       Feature(
//         title: "Left Ear",
//         color: Colors.blue,
//         data: leftEar,
//       ),
//       Feature(
//         title: "Right Ear",
//         color: Colors.green,
//         data: rightEar,
//       ),
//     ];
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Auris'),
//       ),
//       body: Center(
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const SizedBox(height: 40),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   LineGraph(
//                     features: features,
//                     size: const Size(600, 480),
//                     labelY: const [
//                       '10',
//                       '20',
//                       '30',
//                       '40',
//                       '50',
//                       '60',
//                       '70',
//                       '80',
//                       '90',
//                       '100'
//                     ],
//                     labelX: const [
//                       '0',
//                       '125',
//                       '250',
//                       '500',
//                       '1000',
//                       '2000',
//                       '4000',
//                       '8000'
//                     ],
//                     showDescription: true,
//                     graphColor: Colors.black87,
//                   ),
//                   Column(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       const SizedBox(height: 20),
//                       const SizedBox(height: 20),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           ElevatedButton(
//                             style: ButtonStyle(
//                               fixedSize: const MaterialStatePropertyAll(Size(100, 10)),
//                               backgroundColor: MaterialStateColor.resolveWith(
//                                 (Set<MaterialState> states) {
//                                   if (testState1) {
//                                     return Colors.blue;
//                                   } else {
//                                     return Colors.grey;
//                                   }
//                                 },
//                               ),
//                             ),
//                             onPressed: () {
//                               if (testState1 == true) {
//                                 if (currentButtonText_2 == 'Pause') {
//                                   changeButton_2('Resume');
//                                 } else {
//                                   changeButton_2('Pause');
//                                 }
//                               }
//                             },
//                             child: Text(currentButtonText_2),
//                           ),
//                           const SizedBox(width: 20),
//                           ElevatedButton(
//                             style: const ButtonStyle(
//                               fixedSize: MaterialStatePropertyAll(Size(100, 10)),
//                             ),
//                             onPressed: () {
//                               if (currentButtonText_1 == 'Start Test') {
//                                 changeButton_1('End');
//                               } else {
//                                 changeButton_1('Start Test');
//                               }
//                             },
//                             child: Text(currentButtonText_1),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 15),
//                       Text(
//                         '------------------------------ $statementOfTest ------------------------------',
//                         style: const TextStyle(fontSize: 20),
//                       ),
//                       const SizedBox(height: 15),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           ElevatedButton(
//                             style: ButtonStyle(
//                               fixedSize: const MaterialStatePropertyAll(Size(120, 10)),
//                               backgroundColor: MaterialStateColor.resolveWith(
//                                 (Set<MaterialState> states) {
//                                   if (testState1 == true && testState2 == true) {
//                                     return Colors.blue;
//                                   } else {
//                                     return Colors.grey;
//                                   }
//                                 },
//                               ),
//                             ),
//                             onPressed: () {
//                               setState(() {
//                                 if (testState1 == true && testState2 == true) {
//                                   if (leftEar.length < 8) {
//                                     leftEar.add(currentVolume / 100);
//                                     if (leftEar.length == 8) {
//                                       currentFrequencyIndex = 0;
//                                       changeStatement();
//                                     }
//                                   } else if (rightEar.length < 8) {
//                                     rightEar.add(currentVolume / 100);
//                                     if (rightEar.length == 8) {
//                                       currentFrequencyIndex = 0;
//                                       changeStatement();
//                                     }
//                                   } else {
//                                     changeButton_1('Reset Test');
//                                   }
//                                   plusFrequency();
//                                   currentVolume = 60;
//                                 }
//                               });
//                             },
//                             child: const Text('Not Audible'),
//                           ),
//                           const SizedBox(width: 20),
//                           ElevatedButton(
//                             style: ButtonStyle(
//                               fixedSize: const MaterialStatePropertyAll(Size(120, 10)),
//                               backgroundColor: MaterialStateColor.resolveWith(
//                                 (Set<MaterialState> states) {
//                                   if (testState1 == true && testState2 == true) {
//                                     return Colors.blue;
//                                   } else {
//                                     return Colors.grey;
//                                   }
//                                 },
//                               ),
//                             ),
//                             onPressed: () {
//                               setState(() {
//                                 if (testState1 == true && testState2 == true) {
//                                   minusVolume();
//                                 }
//                               });
//                             },
//                             child: const Text('Audible'),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 20),
//                       SizedBox(
//                         width: 500,
//                         child: Slider(
//                           value: currentFrequencyIndex.toDouble(),
//                           min: 0,
//                           max: frequencyValues.length - 1,
//                           divisions: frequencyValues.length - 1,
//                           label: frequencyValues[currentFrequencyIndex].toString(),
//                           onChanged: (double value) {
//                             setState(() {
//                               currentFrequencyIndex = value.toInt();
//                             });
//                           },
//                         ),
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               minusFrequency();
//                             },
//                             child: Container(
//                                 decoration: BoxDecoration(
//                                     color: const Color.fromARGB(255, 52, 194, 219),
//                                     borderRadius: BorderRadius.circular(5)),
//                                 width: 30,
//                                 height: 30,
//                                 child: const Center(child: Icon(Icons.remove))),
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 15),
//                             child: Text(
//                               'Frequency: ${frequencyValues[currentFrequencyIndex]} Hz',
//                               style: const TextStyle(fontSize: 20),
//                             ),
//                           ),
//                           GestureDetector(
//                             onTap: () {
//                               plusFrequency();
//                             },
//                             child: Container(
//                                 decoration: BoxDecoration(
//                                     color: const Color.fromARGB(255, 52, 194, 219),
//                                     borderRadius: BorderRadius.circular(5)),
//                                 width: 30,
//                                 height: 30,
//                                 child: const Center(child: Icon(Icons.add))),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 20),
//                       SizedBox(
//                         width: 500,
//                         child: Slider(
//                           min: 0.0,
//                           max: 80.0,
//                           value: currentVolume,
//                           divisions: 16,
//                           label: '${currentVolume.round()}',
//                           onChanged: (value) {
//                             changeVolume(value);
//                           },
//                         ),
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               minusVolume();
//                             },
//                             child: Container(
//                                 decoration: BoxDecoration(
//                                     color: const Color.fromARGB(255, 52, 194, 219),
//                                     borderRadius: BorderRadius.circular(5)),
//                                 width: 30,
//                                 height: 30,
//                                 child: const Center(child: Icon(Icons.remove))),
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 15),
//                             child: Text(
//                               'Volume: $currentVolume dB',
//                               style: const TextStyle(fontSize: 20),
//                             ),
//                           ),
//                           GestureDetector(
//                             onTap: () {
//                               plusVolume();
//                             },
//                             child: Container(
//                                 decoration: BoxDecoration(
//                                     color: const Color.fromARGB(255, 52, 194, 219),
//                                     borderRadius: BorderRadius.circular(5)),
//                                 width: 30,
//                                 height: 30,
//                                 child: const Center(child: Icon(Icons.add))),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 40),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }