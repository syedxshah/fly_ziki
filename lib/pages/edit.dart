import 'package:flutter/material.dart';
import 'package:fly_ziki/backend/user.dart';

class EditScreen extends StatefulWidget {
  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  Setd de = Setd();
  final _ucontroller = TextEditingController();
  final _pcontroller = TextEditingController();
  var _gcontroller = 0;
  final _ncontroller = TextEditingController();
  final _nucontroller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool m_icon = false;
  bool f_icon = false;

  _submit() async {
    //  String uname,String pass,String name,String Num,String pic,
    int val = await de.upd(
      _ucontroller.text,
      _pcontroller.text,
      _ncontroller.text,
      _nucontroller.text,
      _gcontroller.toString(),
    );
    var part = await de.ExtUser(
      _ucontroller.text,
      _pcontroller.text,
      _ncontroller.text,
      _nucontroller.text,
      _gcontroller.toString(),
    );

    if (val == 1 || part != "Success") {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(child: Text(part)),
          backgroundColor: Colors.red,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(child: Text(part)),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Card(
                    elevation: 10,
                    color: Colors.white,
                    child: SizedBox(
                      height: 90,
                      width: double.infinity,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Enter Yours Details!",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.deepPurple,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
                  child: Card(
                    color: Colors.white,
                    elevation: 10,
                    child: SizedBox(width: double.infinity, height: 50),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Card(
                    elevation: 10,
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: Column(
                        spacing: 10,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 20),
                            child: TextFormField(
                              controller: _ucontroller,
                              decoration: InputDecoration(
                                label: Text("Username"),
                                hintText: "fly@ziki.com",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                            ),
                          ),
                          TextFormField(
                            controller: _ncontroller,
                            decoration: InputDecoration(
                              label: Text("Name"),
                              hintText: "Ali",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                          TextFormField(
                            controller: _nucontroller,
                            decoration: InputDecoration(
                              label: Text("Number"),
                              hintText: "324xxxxxxx",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                          TextFormField(
                            controller: _pcontroller,
                            obscureText: true,
                            decoration: InputDecoration(
                              label: Text("Password"),
                              hintText: "********",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 30,
                              horizontal: 20,
                            ),
                            child: Row(
                              spacing: 30,
                              children: [
                                Text(
                                  "SEX  : ",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.deepPurpleAccent,
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    setState(() {
                                      m_icon = true;
                                      if (m_icon) {
                                        _gcontroller = 0;
                                        f_icon = false;
                                      }
                                    });
                                  },
                                  child: m_icon == true
                                      ? Icon(Icons.male, color: Colors.green)
                                      : Icon(
                                          Icons.male,
                                          color: Colors.deepPurple,
                                        ),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    setState(() {
                                      f_icon = true;
                                      if (f_icon) {
                                        _gcontroller = 1;
                                        m_icon = false;
                                      }
                                    });
                                  },
                                  child: f_icon == true
                                      ? Icon(Icons.female, color: Colors.green)
                                      : Icon(
                                          Icons.female,
                                          color: Colors.deepPurple,
                                        ),
                                ),
                              ],
                            ),
                          ),
                          Divider(),
                          ElevatedButton(
                            onPressed: () {
                              confirmAndLogout(context);
                            },
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(200, 50),
                              backgroundColor: Colors.deepPurple,
                            ),
                            child: Text(
                              "Submit",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void confirmAndLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Confirm Changes"),
          content: const Text("Are you sure you want to save changes ?"),
          actions: [
            TextButton(
              child: const Text("Cancel", style: TextStyle(color: Colors.red)),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text("Yes"),
              onPressed: () async {
                _submit();
              },
            ),
          ],
        );
      },
    );
  }
}
