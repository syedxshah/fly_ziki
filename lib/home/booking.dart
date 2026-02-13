import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fly_ziki/backend/ticket.dart';

class Booking extends StatefulWidget {
  const Booking({super.key});

  @override
  State<Booking> createState() => _BookingState();
}

class _BookingState extends State<Booking> {
  int sflight = 0;
  int sclass = 0;
  int sseats = 0;
  int id = 0;
  DateTime date = DateTime.now();
  FutTicket futTicket = FutTicket();
  Ticket ticket = Ticket();

  final _ccontroller = TextEditingController();
  final _fcontroller = TextEditingController();
  final _scontroller = TextEditingController();
  final _namecontroller = TextEditingController();
  final _ncontroller = TextEditingController();
  final _dcontroller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  _handleticket() async {
    DateTime today = DateTime(DateTime.now().month, DateTime.now().day);
    DateTime selectedDate = DateTime(date.month, date.day);
    if (_formKey.currentState!.validate()) {
      final id = generateSixDigitNumber().toString();
      if (selectedDate.isAfter(today)) {
        await futTicket.ticket(
          _namecontroller.text,
          _ncontroller.text,
          date,
          sflight,
          sclass,
          sseats,
          id,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Center(child: Text("Ticket Booked!  id : $id")),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      } else {
        await futTicket.ticket(
          _namecontroller.text,
          _ncontroller.text,
          date,
          sflight,
          sclass,
          sseats,
          id,
        );
        String result = await ticket.ticket(sflight, sclass, sseats);
        if (result == "Sucess") {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Center(child: Text("Ticket Booked!  id : $id")),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pop(context);
        } else if (result == "Already Booked") {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Center(child: Text("Already Booked")),
              backgroundColor: Colors.red,
            ),
          );
          Navigator.pop(context);
        }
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
                Card(
                  color: Colors.white,
                  elevation: 10,
                  child: Container(
                    height: 80,
                    width: double.infinity,
                    child: Center(
                      child: Text(
                        "Booking",
                        style: TextStyle(
                          color: Colors.deepPurple,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                ),
                Card(
                  color: Colors.white,
                  elevation: 20,
                  child: Container(
                    width: double.infinity,
                    child: Column(
                      spacing: 30,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 30),
                          child: Text(
                            "Enter Your Details Here",
                            style: TextStyle(
                              color: Colors.deepPurple,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                        Container(
                          height: 50,
                          width: 220,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.deepPurple),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: sleflight(),
                        ),
                        Container(
                          height: 50,
                          width: 220,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.deepPurple),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: sflight == 0
                              ? base(a: "Select Class")
                              : sleclass(),
                        ),
                        Container(
                          height: 50,
                          width: 220,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.deepPurple),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: sclass == 0
                              ? base(a: "Select Seats")
                              : sclass == 1
                              ? slebseat()
                              : sclass == 2
                              ? slefseat()
                              : sleeseat(),
                        ),
                        Container(
                          height: 50,
                          width: 220,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.deepPurple),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: sseats == 0
                              ? base(
                                  a: "Select Date ",
                                  a1: Icons.calendar_today_outlined,
                                )
                              : InkWell(
                                  onTap: () async {
                                    DateTime fif = DateTime.now().add(
                                      const Duration(days: 14),
                                    );
                                    DateTime? dateTime = await showDatePicker(
                                      context: context,
                                      initialDate: DateTime.now(),
                                      firstDate: DateTime.now(),
                                      lastDate: fif,
                                    );
                                    if (dateTime != null) {
                                      setState(() {
                                        date = dateTime;
                                        _dcontroller.text =
                                            "${date.day}/${date.month}/${date.year}";
                                      });
                                    }
                                  },
                                  child: Center(
                                    child: Text(
                                      "${date.day}/${date.month}/${date.year}",
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 42),
                          child: TextFormField(
                            controller: _namecontroller,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter Name';
                              }
                              if (int.tryParse(value) != null) {
                                return 'Please enter Name';
                              }
                            },

                            decoration: InputDecoration(
                              hint: Text("Ali"),
                              label: Text("Enter UserName"),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 42),
                          child: TextFormField(
                            controller: _ncontroller,
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter Number';
                              }
                              if (int.tryParse(value) == null) {
                                return 'Please enter Number';
                              }
                            },
                            maxLength: 10,
                            decoration: InputDecoration(
                              prefix: Text("+92"),
                              hint: Text("  3XXXXXXXXX"),
                              label: Text("Enter Number"),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 20,
                            right: 20,
                            bottom: 150,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            spacing: 10,
                            children: [
                              Expanded(
                                child: Container(
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      foregroundColor: Colors.deepPurple,
                                      elevation: 10,
                                    ),
                                    onPressed: () {
                                      _handleticket();
                                    },
                                    child: Container(
                                      width: 90,
                                      child: citem("Buy"),
                                    ),
                                  ),
                                ),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.deepPurple,
                                  elevation: 10,
                                ),
                                onPressed: () {
                                  setState(() {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return seatpic();
                                      },
                                    );
                                  });
                                },
                                child: Container(child: citem("Seats")),
                              ),
                            ],
                          ),
                        ),
                      ],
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

  int generateSixDigitNumber() {
    var rng = Random();
    return 100000 + rng.nextInt(900000);
  }

  Widget base({String a = "Select", IconData a1 = CupertinoIcons.down_arrow}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 20,
      children: [
        Text(
          a,
          style: TextStyle(
            color: Colors.deepPurple,
            fontWeight: FontWeight.bold,
          ),
        ),
        Icon(a1, color: Colors.deepPurple),
      ],
    );
  }

  Widget sleflight() {
    return PopupMenuButton<int>(
      child: sflight == 0
          ? base(a: "Select Flight")
          : sflight == 1
          ? fitem("Sialkot", "Islamabad")
          : sflight == 2
          ? fitem("Islamabad", "Sialkot")
          : sflight == 3
          ? fitem("Sialkot", "Karachi")
          : sflight == 4
          ? fitem("Karachi", "Sialkot")
          : sflight == 5
          ? fitem("Lahore", "Islamabad")
          : sflight == 6
          ? fitem("Islamabad", "Lahore")
          : sflight == 7
          ? fitem("Peshawar", "Karachi")
          : fitem("Karachi", "Peshawar"),

      itemBuilder: (BuildContext context) => [
        PopupMenuItem(
          height: 30,
          value: 1,
          child: fitem("Sialkot", "Islamabad"),
        ),
        PopupMenuItem(
          height: 30,
          value: 2,
          child: fitem("Islamabad", "Sialkot"),
        ),
        PopupMenuItem(height: 30, value: 3, child: fitem("Sialkot", "Karachi")),
        PopupMenuItem(height: 30, value: 4, child: fitem("Karachi", "Sialkot")),
        PopupMenuItem(
          height: 30,
          value: 5,
          child: fitem("Lahore", "Islamabad"),
        ),
        PopupMenuItem(
          height: 30,
          value: 6,
          child: fitem("Islamabad", "Lahore"),
        ),
        PopupMenuItem(
          height: 30,
          value: 7,
          child: fitem("Peshawar", "Karachi"),
        ),
        PopupMenuItem(
          height: 30,
          value: 8,
          child: fitem("Karachi", "Peshawar"),
        ),
      ],
      onSelected: (value) {
        setState(() {
          sflight = value;
          _fcontroller.text = sflight.toString();
        });
      },
    );
  }

  Widget fitem(String val, String val2) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 10,
      children: [
        Text(
          val,
          style: TextStyle(
            color: Colors.deepPurple,
            fontWeight: FontWeight.bold,
          ),
        ),
        Icon(CupertinoIcons.right_chevron, color: Colors.deepPurple),
        Text(
          val2,
          style: TextStyle(
            color: Colors.deepPurple,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget sleclass() {
    return PopupMenuButton<int>(
      child: sclass == 0
          ? base(a: "Select Class")
          : sclass == 1
          ? citem("Bussniess Class")
          : sclass == 2
          ? citem("First Class")
          : citem("Ecconomy Class"),

      itemBuilder: (BuildContext context) => [
        PopupMenuItem(height: 30, value: 1, child: citem("Bussniess Class")),
        PopupMenuItem(height: 30, value: 2, child: citem("First Class")),
        PopupMenuItem(height: 30, value: 3, child: citem("Ecconomy Class")),
      ],
      onSelected: (value) {
        setState(() {
          sclass = value;
          _ccontroller.text = sclass.toString();
        });
      },
    );
  }

  Widget citem(String val) {
    return Center(
      child: Text(
        val,
        style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget slefseat() {
    return PopupMenuButton<int>(
      child: sseats == 0
          ? base(a: "Select Seat")
          : sseats == 1
          ? citem("F1")
          : sseats == 2
          ? citem("F2")
          : sseats == 3
          ? citem("F3")
          : sseats == 4
          ? citem("F4")
          : sseats == 5
          ? citem("F5")
          : sseats == 6
          ? citem("F6")
          : sseats == 7
          ? citem("F7")
          : citem("F8"),

      itemBuilder: (BuildContext context) => [
        PopupMenuItem(height: 30, value: 1, child: citem("F1")),
        PopupMenuItem(height: 30, value: 2, child: citem("F2")),
        PopupMenuItem(height: 30, value: 3, child: citem("F3")),
        PopupMenuItem(height: 30, value: 4, child: citem("F4")),
        PopupMenuItem(height: 30, value: 5, child: citem("F5")),
        PopupMenuItem(height: 30, value: 6, child: citem("F6")),
        PopupMenuItem(height: 30, value: 7, child: citem("F7")),
        PopupMenuItem(height: 30, value: 8, child: citem("F8")),
      ],
      onSelected: (value) {
        setState(() {
          sseats = value;
          _scontroller.text = sseats.toString();
        });
      },
    );
  }

  Widget slebseat() {
    return PopupMenuButton<int>(
      child: sseats == 0
          ? base(a: "Select Seat")
          : sseats == 1
          ? citem("B1")
          : sseats == 2
          ? citem("B2")
          : sseats == 3
          ? citem("B3")
          : sseats == 4
          ? citem("B4")
          : sseats == 5
          ? citem("B5")
          : citem("B8"),

      itemBuilder: (BuildContext context) => [
        PopupMenuItem(height: 30, value: 1, child: citem("B1")),
        PopupMenuItem(height: 30, value: 2, child: citem("B2")),
        PopupMenuItem(height: 30, value: 3, child: citem("B3")),
        PopupMenuItem(height: 30, value: 4, child: citem("B4")),
        PopupMenuItem(height: 30, value: 5, child: citem("B5")),
        PopupMenuItem(height: 30, value: 6, child: citem("B6")),
      ],
      onSelected: (value) {
        setState(() {
          sseats = value;
          _scontroller.text = sseats.toString();
        });
      },
    );
  }

  Widget sleeseat() {
    return PopupMenuButton<int>(
      child: sseats == 0
          ? base(a: "Select Seat")
          : sseats == 1
          ? citem("E1")
          : sseats == 2
          ? citem("E2")
          : sseats == 3
          ? citem("E3")
          : sseats == 4
          ? citem("E4")
          : sseats == 5
          ? citem("E5")
          : sseats == 6
          ? citem("E6")
          : sseats == 7
          ? citem("E7")
          : sseats == 8
          ? citem("E8")
          : sseats == 9
          ? citem("E9")
          : sseats == 10
          ? citem("E10")
          : sseats == 11
          ? citem("E11")
          : sseats == 12
          ? citem("E12")
          : sseats == 13
          ? citem("E13")
          : sseats == 14
          ? citem("E14")
          : sseats == 15
          ? citem("E15")
          : citem("E16"),

      itemBuilder: (BuildContext context) => [
        PopupMenuItem(height: 30, value: 1, child: citem("E1")),
        PopupMenuItem(height: 30, value: 2, child: citem("E2")),
        PopupMenuItem(height: 30, value: 3, child: citem("E3")),
        PopupMenuItem(height: 30, value: 4, child: citem("E4")),
        PopupMenuItem(height: 30, value: 5, child: citem("E5")),
        PopupMenuItem(height: 30, value: 6, child: citem("E6")),
        PopupMenuItem(height: 30, value: 7, child: citem("E7")),
        PopupMenuItem(height: 30, value: 8, child: citem("E8")),
        PopupMenuItem(height: 30, value: 9, child: citem("E9")),
        PopupMenuItem(height: 30, value: 10, child: citem("E10")),
        PopupMenuItem(height: 30, value: 11, child: citem("E11")),
        PopupMenuItem(height: 30, value: 12, child: citem("E12")),
        PopupMenuItem(height: 30, value: 13, child: citem("E13")),
        PopupMenuItem(height: 30, value: 14, child: citem("E14")),
        PopupMenuItem(height: 30, value: 15, child: citem("E15")),
        PopupMenuItem(height: 30, value: 16, child: citem("E16")),
      ],
      onSelected: (value) {
        setState(() {
          sseats = value;
          _scontroller.text = sseats.toString();
        });
      },
    );
  }

  Widget seatpic() {
    return AlertDialog(
      title: Text("Seats On Plan ✈️"),
      content: Image.asset("assets/images/seats.png"),
      actions: [
        ElevatedButton(
          style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all<Color>(
              Colors.deepPurple,
            ),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("Close", style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
