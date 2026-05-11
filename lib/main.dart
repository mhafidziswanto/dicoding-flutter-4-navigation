import 'package:flutter/material.dart';
// import 'package:flutter_app/scrollable_widget/listview_default_widget.dart';
// import 'package:flutter_app/scrollable_widget/listview_builder_widget.dart';
import 'package:flutter_app/scrollable_widget/listview_separated_widget.dart';
// import 'package:flutter_app/scrollable_widget/listview_dynamic_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: const ListViewDynamicWidget(),
      home: const ListViewSeparatedWidget(),
      // home: const ListViewBuilderWidget(),
      // home: const ListViewDefaultWidget(),
    );
  }
}