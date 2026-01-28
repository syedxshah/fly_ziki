import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fly_ziki/utils/routes.dart';


class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String name = "Root";

  String password = "Admin123";

  final _ucontroller = TextEditingController();

  final _pcontroller = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  _moveToHome(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      if (_ucontroller.text == name && _pcontroller.text == password) {
        
        // Use pushReplacementNamed to prevent users from going back to the login page.
        Navigator.pushReplacementNamed(context, MyRoutes.homeRoute);
      }
    }
  }

  @override
  void dispose() {
    _ucontroller.dispose();
    _pcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Column(
                  children: [
                    Image.asset(
                      "assets/images/icon.png",
                      width: 300,
                      height: 300,
                      fit: BoxFit.fitWidth,
                    ),
                  ],
                ),

                SizedBox(height: 20),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20.0),
                        child: Text(
                          "Welcome  Back 👋",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                      ),
                      TextFormField(
                        controller: _ucontroller,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Username cannot be empty";
                          } else if (value != name) {
                            return "Incorrect Username";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: "Enter Username",
                          labelText: "Username",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                          prefixIcon: Icon(CupertinoIcons.person),
                        ),
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        controller: _pcontroller,
                        obscureText: true,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Password cannot be empty";
                          } else if (value.length < 6) {
                            return "Password should Be 6 characters long";
                          } else if (value != password) {
                            return "Incorrect Password";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: "Enter Password",
                          labelText: "Password",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                          prefixIcon: Icon(CupertinoIcons.lock),
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 50,
                            width: 120,
                            child: Material(
                              color: Colors.deepPurple,
                              borderRadius: BorderRadius.circular(10),
                              child: InkWell(
                                onTap: () => _moveToHome(context),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 12,
                                    horizontal: 24,
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Login",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 20),
                          SizedBox(
                            height: 50,
                            width: 120,
                            child: Material(
                              color: Colors.deepPurple,
                              borderRadius: BorderRadius.circular(10),
                              child: InkWell(
                                onTap: () =>
                                    Navigator.pushNamed(context, '/register'),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 12,
                                    horizontal: 24,
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Register",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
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
