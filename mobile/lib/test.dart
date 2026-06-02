import 'package:fl_three_state_switch/fl_three_state_switch.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp()); // Use MyApp instead of MyHomePage
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MyHomePage(), // Set MyHomePage as the home widget
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  SwitchState _state = SwitchState.start;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Three State Switch Demo"),
      ),
      body: Center(
        child:FlThreeStateSwtich(
          onChanged: (state) {
            setState(() {
              _state = state;
            });
          },
          state: _state,
          dotColor: Colors.amber,
          startBackgroundColor: Colors.red,
          middleBackgroundColor: Colors.green,
          endBackgroundColor: Colors.blue,

        ),
      ),
    );
  }
}