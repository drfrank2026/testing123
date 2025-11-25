import 'package:flutter/material.dart';
import '/HomePage/homePage.dart';

class Login extends StatefulWidget {
  Login({super.key});
  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State {
  final TextEditingController NameController = TextEditingController();
  final TextEditingController PassController = TextEditingController();
  void _check() {
    if (NameController.text == 'admin' && PassController.text == 'admin123') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (BuildContext context) {
            return HomePage();
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Log In ")),
        backgroundColor: Colors.amber,
      ),
      body: Column(
        children: [
          TextField(
            controller: NameController,
            decoration: InputDecoration(labelText: 'User Name'),
          ),
          SizedBox(height: 10),
          TextField(
            controller: PassController,
            decoration: InputDecoration(labelText: 'Password'),
            obscureText: true,
          ),
          SizedBox(height: 10),
          ElevatedButton(child: Text('Login'), onPressed: _check),
        ],
      ),
    );
  }
}
