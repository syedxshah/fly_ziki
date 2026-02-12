import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fly_ziki/backend/bcheck.dart';
import 'package:fly_ziki/backend/flight.dart';
import 'package:fly_ziki/pages/Login_page.dart';
import 'package:fly_ziki/utils/routes.dart';
import 'package:fly_ziki/backend/user.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final dummylist = List.generate(8, (index) => data.flights[index]);

  User u = User();
  Setd d = Setd();

  int _currentIndex = 0;
  int _expandedIndex = -1;
  String name = "";
  String hemail = "*****@***.***";
  String hnum = "+92*****";
  String mail = "";
  String num = "";
  int pi = 0;
  late bool mail_ = false, num_ = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Ensures the background isn't black
      body: SafeArea(
        child: Column(
          children: [
            _custombar(), // Your existing top bar
            const SizedBox(height: 20),
            _screen(),
            // We use Expanded so the Grid fills the remaining space
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) async {
          if (index == 2) {
            List<dynamic> details = await d.set();
            if (details[2] != "N/A") {
              details[2] = ('+92${details[2]}');
            }

            setState(() {
              name = details[3];
              mail = details[0];
              num = details[2];
              pi = int.tryParse(details[4]) ?? 0;
              _currentIndex = index;
            });
          } else {
            setState(() {
              _currentIndex = index;
            });
          }
        },
        selectedItemColor: Colors.deepPurple,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.house_alt, size: 24.0),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.paperplane, size: 24.0),
            label: "Flight",
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person, size: 24.0),
            label: "Account",
          ),
        ],
      ),
    );
  }

  Widget _gridItem(IconData icon, String title) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            blurRadius: 5,
            spreadRadius: 2,
          ),
        ],
      ),
      child: InkWell(
        onTap: () {
          if (title == "Bookings") {
            Navigator.pushNamed(context, MyRoutes.bookingRoute);
          } else if (title == "Destinations") {
            Navigator.pushNamed(context, MyRoutes.destinationRoute);
          } else if (title == "Alerts") {
            Navigator.pushNamed(context, MyRoutes.alertRoute);
          } else if (title == "Schedules") {
            Navigator.pushNamed(context, MyRoutes.scheduleRoute);
          } else if (title == "Support") {
            Navigator.pushNamed(context, MyRoutes.supportRoute);
          }
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.deepPurple),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _listview(IconData icon, String title, String destination, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Card(
        color: Colors.white,
        child: InkWell(
          onTap: () {
            setState(() {
              _expandedIndex = index; // Set this index as expanded
            });
          },
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Row(
              children: [
                Icon(icon),
                const SizedBox(width: 20),
                Text(title),
                const SizedBox(width: 20),
                Icon(CupertinoIcons.arrow_right),
                const SizedBox(width: 20),
                Text(destination),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _custombar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset("assets/images/icon.png", height: 90, width: 90),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Fly Ziki",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            Text("Effortless Travel", style: TextStyle(color: Colors.grey)),
          ],
        ),
        const SizedBox(width: 40),
      ],
    );
  }

  Widget _home() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 15,

          children: [
            _gridItem(CupertinoIcons.airplane, "Bookings"),
            _gridItem(CupertinoIcons.map_pin_ellipse, "Destinations"),
            _gridItem(CupertinoIcons.bell, "Alerts"),
            _gridItem(CupertinoIcons.calendar_today, "Schedules"),
            _gridItem(CupertinoIcons.chat_bubble, "Support"),
          ],
        ),
      ),
    );
  }

  Widget _flight() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: ListView.builder(
          itemCount: dummylist.length,
          itemBuilder: (context, index) {
            if (_expandedIndex == index) {
              return _listviewdetail(
                CupertinoIcons.airplane,
                dummylist[index].fly,
                dummylist[index].land,
                dummylist[index].dec,
                index,
              );
            } else {
              return _listview(
                CupertinoIcons.airplane,
                dummylist[index].fly,
                dummylist[index].land,
                index,
              );
            }
          },
        ),
      ),
    );
  }

  Widget _profile() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          children: [
            Card(
              color: Colors.white,
              child: Container(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 250,
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 20,
                                  top: 20,
                                  left: 30,
                                  right: 10,
                                ),
                                child: Row(
                                  spacing: 30,
                                  children: [
                                    Text(
                                      "Profile:",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      name,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 30),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  spacing: 00,
                                  children: [
                                    Text(
                                      mail_ == false ? hemail : mail,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(0.0),
                                      child: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            mail_ = !mail_;
                                          });
                                        },
                                        icon: mail_ == false
                                            ? Icon(
                                                CupertinoIcons.eye_fill,
                                                size: 12,
                                              )
                                            : Icon(
                                                CupertinoIcons.eye_slash_fill,
                                                size: 12,
                                              ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.only(left: 30),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  spacing: 10,
                                  children: [
                                    Text(
                                      num_ == false ? hnum : num,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () {
                                        setState(() {
                                          num_ = !num_;
                                        });
                                      },
                                      icon: num_ == false
                                          ? Icon(
                                              CupertinoIcons.eye_fill,
                                              size: 12,
                                            )
                                          : Icon(
                                              CupertinoIcons.eye_slash_fill,
                                              size: 12,
                                            ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundImage: pi == 0
                                  ? AssetImage("assets/images/boy_pic.png")
                                  : AssetImage("assets/images/girl_pic.png"),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Divider(),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 50,
                        vertical: 8,
                      ),
                      child: InkWell(
                        child: SizedBox(
                          child: InkWell(
                            onTap: () {
                              Navigator.pushNamed(context, MyRoutes.editRoute);
                            },
                            child: Text(
                              "Edit",
                              style: TextStyle(
                                color: Colors.deepPurple,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            InkWell(
              onTap: () {
                showcredit();
              },
              child: Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    spacing: 8,
                    children: [
                      Icon(CupertinoIcons.person_3_fill),
                      Text("Credit"),
                    ],
                  ),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                _showLogoutDialog();
              },
              child: Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    spacing: 8,
                    children: [Icon(Icons.logout_rounded), Text("Logout")],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _screen() {
    if (_currentIndex == 0) {
      return _home();
    } else if (_currentIndex == 1) {
      return _flight();
    } else {
      return _profile();
    }
  }

  Widget _listviewdetail(
    IconData icon,
    String title,
    String destination,
    String dec,
    int index,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Card(
        color: Colors.deepPurple,
        child: InkWell(
          onTap: () {
            setState(() {
              _expandedIndex = -1;
            });
          },
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(icon),
                    const SizedBox(width: 20),
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const Icon(CupertinoIcons.arrow_right),
                    Text(destination),
                  ],
                ),
                const Divider(),
                Text(dec),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog() {
    check c = check();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Logout"),
          content: const Text("Are you sure you want to log out?"),
          actions: [
            // 1. The Cancel Button: Just closes the dialog
            TextButton(
              child: const Text("Cancel"),
              onPressed: () => Navigator.pop(context),
            ),

            // 2. The Logout Button: Clears state and goes to Login
            TextButton(
              child: const Text("Logout", style: TextStyle(color: Colors.red)),
              onPressed: () async {
                // Reset the file state using your check class
                // Assuming you want to set it back to the "not logged in" state
                await c.rpvalue();
                await u.deldetails();

                // Navigate to Login and clear all history
                if (mounted) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                    (route) => false,
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }

  void showcredit() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Credit 💎"),
          content: SizedBox(
            height: 150,
            child: const Column(
              children: [
                Text("Our Team Members"),
                Text("Mr Zakriah   259"),
                Text("Mr Arslan    276"),
                Text("Mr Abdullah   258"),
                Text("Mr Ansar      267"),
              ],
            ),
          ),
          actions: [
            TextButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: Icon(Icons.thumb_up_sharp),
              label: Text("Great Work"),
            ),
          ],
        );
      },
    );
  }
}
