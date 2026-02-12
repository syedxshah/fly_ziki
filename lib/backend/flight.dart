class data {
  static final flights = [
    flight(
      "Sialkot",
      "Islamabad",
      "Departure time : 12:00 AM - Arrived lib/backend/flight.dart: 01:00 AM",
    ),
    flight(
      "Islamabad",
      "Sialkot",
      "Departure time : 01:00 AM - Arrived : 02:00 AM",
    ),
    flight(
      "Sialkot",
      "Karachi",
      "Departure time : 03:30 AM - Arrived : 05:30 AM",
    ),
    flight(
      "Karachi",
      "Sialkot",
      "Departure time : 06:00 AM - Arrived : 08:00 AM",
    ),
    flight(
      "Lahore",
      "Islamabad",
      "Departure time : 09:15 AM - Arrived : 10:00 AM",
    ),
    flight(
      "Islamabad",
      "Lahore",
      "Departure time : 11:30 AM - Arrived : 12:15 PM",
    ),
    flight(
      "Peshawar",
      "Karachi",
      "Departure time : 02:00 PM - Arrived : 04:30 PM",
    ),
    flight(
      "Karachi",
      "Peshawar",
      "Departure time : 05:00 PM - Arrived : 07:30 PM",
    ),
  ];
}

class flight {
  final String fly;
  final String land;
  final String dec;

  flight(this.fly, this.land, this.dec);
}
