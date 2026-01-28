import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  int _expandedIndex = -1;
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
      // This is where you "draw" the navigation bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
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
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: Colors.deepPurple),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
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

  Widget _listviewdetail(
    IconData icon,
    String title,
    String destination,
    int index,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Card(
        color: Colors.deepPurple, // Highlight the expanded card
        child: InkWell(
          onTap: () {
            setState(() {
              _expandedIndex = -1; // Collapse when clicked again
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
                const Text(
                  "Details are shown here! Extra info about your flight...",
                ),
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
          itemCount: 8,
          itemBuilder: (context, index) {
            if (_expandedIndex == index) {
              return _listviewdetail(
                CupertinoIcons.airplane,
                "Source",
                "Destination",
                index,
              );
            } else {
              return _listview(
                CupertinoIcons.airplane,
                "Source",
                "Destination",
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
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            Text(
              "Kya Ry Bhikmangay",
              style: TextStyle(
                color: Colors.deepPurple,
                fontSize: 24,
                fontWeight: FontWeight.bold,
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
}
