import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fly_ziki/backend/user.dart';
import 'package:fly_ziki/utils/routes.dart';
import 'package:fly_ziki/backend/blogin.dart';
import 'package:fly_ziki/backend/bcheck.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _ucontroller = TextEditingController();
  final _pcontroller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final AuthService _auth = AuthService();
  final check _c = check();
  final User u = User();

  _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      bool success = await _auth.validateUser(
        _ucontroller.text,
        _pcontroller.text,
      );

      if (success) {
        await _c.repvalue();
        await u.copydetails(_ucontroller.text, _pcontroller.text);
        Navigator.pushReplacementNamed(context, MyRoutes.homeRoute);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Invalid Credentials"),
            backgroundColor: Colors.red,
          ),
        );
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
                        "Welcome Back 👋",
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
                          labelText: "Username",
                          prefixIcon: Icon(CupertinoIcons.person),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        validator: (v) => v!.isEmpty ? "Enter username" : null,
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        controller: _pcontroller,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: "Password",
                          prefixIcon: Icon(CupertinoIcons.lock),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        validator: (v) => v!.isEmpty ? "Enter password" : null,
                      ),
                      SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: _handleLogin,
                            child: Text("Login"),
                          ),
                          SizedBox(width: 10),
                          TextButton(
                            onPressed: () =>
                                Navigator.pushNamed(context, '/register'),
                            child: Text("Register"),
                          ),
                        ],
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
