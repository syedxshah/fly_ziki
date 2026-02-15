import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fly_ziki/backend/ticketfound.dart';

class Destination extends StatefulWidget {
  const Destination({super.key});

  @override
  State<Destination> createState() => _DestinationState();
}

class _DestinationState extends State<Destination> {
  final _formKey = GlobalKey<FormState>();
  final _idcontroller = TextEditingController();
  TicketFound _f = TicketFound();

  _foundticket() async {
    if (_formKey.currentState!.validate()) {
      // 1. Fetch data only once
      final List part = await _f.ticketfound(_idcontroller.text);

      // 2. Check content (index 0 is name, if 'N/A' it means not found)
      if (part[0] == 'N/A') {
        // 3. Show SnackBar BEFORE the dialog
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Center(child: Text("Error: Ticket Not Found")),
            backgroundColor: Colors.red,
          ),
        );

        showDialog(
          context: context,
          builder: (context) =>
              fticket('N/A', 'N/A', 'N/A', 'N/A', 'N/A', 'N/A'),
        );
      } else {
        // Ticket Found
        showDialog(
          context: context,
          builder: (context) {
            return fticket(
              part[0],
              part[1],
              part[2],
              part[3],
              part[4],
              part[5],
            );
          },
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Card(
                elevation: 10,
                color: Colors.white,
                child: Container(
                  height: 80,
                  width: double.infinity,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Destination",
                        style: TextStyle(
                          color: Colors.deepPurple,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Card(
                  elevation: 10,
                  color: Colors.white,
                  child: Container(
                    width: double.infinity,
                    child: Column(
                      spacing: 50,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 30),
                          child: Text(
                            "Search Here ",
                            style: TextStyle(
                              color: Colors.deepPurple,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 42),
                          child: TextFormField(
                            controller: _idcontroller,
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty)
                                return "Enter Id";
                              if (int.tryParse(value) == null)
                                return "Enter Valid Id";
                              if (value.length != 6)
                                return "Id Contain 6 Digits";
                              return null; // Add this
                            },
                            maxLength: 6,
                            decoration: InputDecoration(
                              hint: Text("XXXXXX"),
                              label: Text("ID"),
                              suffixIcon: Icon(
                                CupertinoIcons.search_circle_fill,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          height: 50,
                          width: 220,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.deepPurple,
                              elevation: 5,
                            ),
                            onPressed: () => _foundticket(),

                            child: Text("Search"),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget fticket(
    String name,
    String num,
    String date,
    String flight,
    String seat,
    String id,
  ) {
    return AlertDialog(
      title: Text('Ticket'),
      content: Container(
        height: 250,
        child: Column(
          children: [
            customrow('Name : ', name),
            customrow('Number : ', '+92$num'),
            customrow('Date : ', date),
            customrow(
              'Flight :',
              flight == '1'
                  ? 'Sialkot - Islamabad'
                  : flight == '2'
                  ? 'Islamabad - Sialkot'
                  : flight == "3"
                  ? 'Sialkot - Karachi'
                  : flight == "4"
                  ? 'Karachi - Sialkot'
                  : flight == '5'
                  ? 'Lahore - Islamabad'
                  : flight == '6'
                  ? 'Islamabad - Lahore'
                  : flight == '7'
                  ? 'Peshawar - Karachi'
                  : flight == '8'
                  ? 'Karachi - Peshawar'
                  : 'N/A',
            ),
            customrow('Seat : ', seat),
            customrow('ID : ', id),
          ],
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('Okk!'),
        ),
      ],
    );
  }

  Widget customrow(String var1, String var2) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        children: [
          Text(
            var1,
            style: TextStyle(
              color: Colors.deepPurple,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            var2,
            style: TextStyle(
              color: Colors.deepPurple,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Future<String> flight(String fli) async {
    String a = "";
    if (fli == '1') {
      a = "Sialkot - Islamabad";
    } else if (fli == '2') {
      a = "Islamabad -Sialkot";
    } else if (fli == '3') {
      a = "Sialkot - Karachi";
    } else if (fli == '4') {
      a = "Karachi - Sialkot";
    } else if (fli == '5') {
      a = "Lahore - Islamabad";
    } else if (fli == '6') {
      a = "Islamabad - Lahore";
    } else if (fli == '7') {
      a = "Peshawar - Karachi";
    } else if (fli == '8') {
      a = "Karachi - Peshawar";
    } else {
      return a;
    }
    return a;
  }
}
