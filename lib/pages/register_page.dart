import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:fly_ziki/backend/blogin.dart';

class RegisterPage extends StatefulWidget {
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _ucontroller = TextEditingController();
  final _pcontroller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final AuthService _auth = AuthService();

  _handleRegister() async {
    if (_formKey.currentState!.validate()) {
      int result = await _auth.registerUser(
        _ucontroller.text,
        _pcontroller.text,
      );

      if (result == 1) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Account Created!")));
        Navigator.pop(context); // Go back to Login
      } else if (result == 2) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Username already exists")));
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error saving data")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset("assets/images/icon.png", width: 300, height: 300),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    children: [
                      Text(
                        "Create Account 👋",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        controller: _ucontroller,
                        decoration: InputDecoration(
                          labelText: "New Username",
                          prefixIcon: Icon(CupertinoIcons.person_add),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        validator: (v) =>
                            v!.isEmpty ? "Choose a username" : null,
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        controller: _pcontroller,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: "New Password",
                          prefixIcon: Icon(CupertinoIcons.lock_circle),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        validator: (v) =>
                            v!.length < 6 ? "Min 6 characters" : null,
                      ),
                      SizedBox(height: 30),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(200, 50),
                          backgroundColor: Colors.deepPurple,
                        ),
                        onPressed: _handleRegister,
                        child: Text(
                          "Register Now",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
