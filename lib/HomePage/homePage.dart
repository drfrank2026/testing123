import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      title: 'Home Page',
      home: Scaffold(
        appBar: AppBar(
          title: Center(child: Text('Home Page')),
          backgroundColor: Colors.amberAccent,
        ),
        body: Center(child: Text('Welcome to my home page')),
      ),
    );
  }
}
