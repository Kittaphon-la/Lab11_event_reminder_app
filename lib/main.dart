import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'ui/state/event_provider.dart';
import 'ui/state/category_provider.dart';
import 'ui/screens/home_screen.dart';

void main() {
  runApp(const EventApp());
}

class EventApp extends StatelessWidget {
  const EventApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => EventProvider()),
        ChangeNotifierProvider(create: (_) => CategoryProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Event Reminder",
        theme: ThemeData(
          fontFamily: "Roboto",
          scaffoldBackgroundColor: Colors.transparent,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}