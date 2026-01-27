import 'package:campusconnect/student/login.dart';
import 'package:campusconnect/student/register.dart';
import 'package:flutter/material.dart';

class View_bookings extends StatefulWidget {
  const View_bookings({super.key});

  @override
  State<View_bookings> createState() => _View_bookingsState();
}

List<dynamic> request = [];

class _View_bookingsState extends State<View_bookings> {
  Future<void> get_requests(context) async {
    try {
      final response = await dio.get('$baseurl/Bus_Booking_API/$loginid');
      print(response.data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.data);
        setState(() {
          request = response.data;
        });

        print(' fetched');
      } else {
        print(' failed');
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    get_requests(context);
    print(loginid);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 218, 243, 236),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/logo1.png',
                    width: 100,
                    height: 100,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Campus Connect',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
                ),
                SizedBox(height: 90),
                Text(
                  'VIEW BOOKINGS',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
                ),
                SizedBox(height: 30),
                ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: request.length, // <-- FIXED
                  itemBuilder: (context, index) {
                    final item = request[index];

                    return Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Card(
                        child: ListTile(
                          leading: Icon(
                            Icons.bus_alert_sharp,
                            color: const Color.fromARGB(255, 91, 148, 195),
                          ),

                          title: Padding(
                            padding: const EdgeInsets.only(top: 8, bottom: 5),
                            child: Text(
                              item['username'] ?? 'No Name',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Phone: ${item['phone']}"),
                              SizedBox(height: 10),
                              Text("Admission No: ${item['addmissionNumber']}"),
                              SizedBox(height: 10),
                              Text("Bus ID: ${item['BUSID']}"),
                              SizedBox(height: 10),
                              Text("Date: ${item['Date']}"),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
