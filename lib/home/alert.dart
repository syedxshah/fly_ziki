import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fly_ziki/backend/ticketfound.dart';

class Alert extends StatefulWidget {
  const Alert({super.key});

  @override
  State<Alert> createState() => _AlertState();
}

class _AlertState extends State<Alert> {
  TicketFound t = TicketFound();
  late Future<List<dynamic>> _ticketData;

  @override
  void initState() {
    super.initState();
    // We chain the futures: Get the ID first, then get the ticket data
    _ticketData = t.dataticket('').then((id) => t.ticketfound(id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300], // Slightly lighter grey for contrast
      body: SafeArea(
        child: Column(
          children: [
            // Header
            SizedBox(
              width: double.infinity,
              height: 80,
              child: Card(
                color: Colors.white,
                elevation: 10,
                child: Center(
                  child: Text(
                    'Alert',
                    style: TextStyle(
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 50),
            // Data Section
            Expanded(
              child: FutureBuilder<List<dynamic>>(
                future: _ticketData,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  } else if (!snapshot.hasData) {
                    return const Center(child: Text("No data found"));
                  }

                  final data = snapshot.data!;
                  // Assuming your data list has 6 items matching your labels
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    color: Colors.white,
                    elevation: 20,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: SingleChildScrollView(
                      // Added to prevent overflow on small screens
                      child: Column(
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 20),
                            child: Text(
                              'Ticket Details',
                              style: TextStyle(
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          // Pass the actual data from your backend here
                          customrow(
                            'Name',
                            data.length > 0 ? data[0].toString() : 'N/A',
                          ),
                          customrow(
                            'Number',
                            data.length > 1 ? data[1].toString() : 'N/A',
                          ),
                          customrow(
                            'Date',
                            data.length > 2 ? data[2].toString() : 'N/A',
                          ),
                          customrow(
                            'Seat',
                            data.length > 4 ? data[4].toString() : 'N/A',
                          ),
                          customrow(
                            'Flight',
                            data.length > 3 || data[3].toString() == '1'
                                ? 'Sialkot - Islamabad'
                                : data.length > 3 || data[3].toString() == '2'
                                ? 'Islamabad - Sialkot'
                                : data.length > 3 || data[3].toString() == '3'
                                ? 'Sialkot - Karachi'
                                : data.length > 3 || data[3].toString() == '4'
                                ? 'Karachi - Sialkot'
                                : data.length > 3 || data[3].toString() == '5'
                                ? 'Lahore - Islamabad'
                                : data.length > 3 || data[3].toString() == '6'
                                ? 'Islamabad - Lahore'
                                : data.length > 3 || data[3].toString() == '7'
                                ? 'Peshawar - Karachi'
                                : data.length > 3 || data[3].toString() == '8'
                                ? 'Karachi - Peshawar'
                                : 'N/A',
                          ),
                          customrow(
                            'Id',
                            data.length > 5 ? data[5].toString() : 'N/A',
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget customrow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 80, // Fixed width for labels so colons align
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.deepPurple,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Text(
            ":  ",
            style: TextStyle(
              color: Colors.deepPurple,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
