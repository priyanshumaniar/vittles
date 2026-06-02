import 'package:flutter/material.dart';
import 'package:frontend_vittles/utils/route_config.dart';
import 'package:frontend_vittles/utils/route_constants.dart';

void main() {
  runApp(const MyApp());
}

final navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override

  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      initialRoute: homeRoute,
      onGenerateRoute: RouteConfig.generateRoute,
    );
  }
}
