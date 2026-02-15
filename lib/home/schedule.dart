import 'package:flutter/material.dart';
import 'package:fly_ziki/backend/ticketfound.dart';

class Schedule extends StatefulWidget {
  const Schedule({super.key});

  @override
  State<Schedule> createState() => _ScheduleState();
}

class _ScheduleState extends State<Schedule> {
  TicketFound t = TicketFound();
  late Future<List<String>> _ticketData;

  @override
  void initState() {
    super.initState();

    _ticketData = t.id();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: SafeArea(
        child: Column(
          children: [
            // Header Card
            Card(
              elevation: 10,
              color: Colors.white,
              child: SizedBox(
                width: double.infinity,
                height: 80,
                child: Center(
                  child: Text(
                    'Schedule',
                    style: TextStyle(
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: FutureBuilder<List<String>>(
                future: _ticketData,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text("No tickets found"));
                  }

                  final parts = snapshot.data!;
                  return Card(
                    elevation: 10,
                    color: Colors.white,
                    child: ListView.builder(
                      itemCount: parts.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 5,
                            horizontal: 20,
                          ),
                          child: customlist(parts[index]),
                        );
                      },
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

  Widget customlist(String var1) {
    return Card(
      color: Colors.white,
      elevation: 10,
      child: ListTile(title: Text(var1)),
    );
  }
}
