import 'package:campusconnect/student/register.dart';
import 'package:flutter/material.dart';

class View_bookings extends StatefulWidget {
  const View_bookings({super.key});

  @override
  State<View_bookings> createState() => _View_bookingsState();
}

List<dynamic> request = [];

class _View_bookingsState extends State<View_bookings> {
  Future<void> get_buses(context) async {
    try {
      final response = await dio.get('$baseurl/Bus_API');
      print(response.data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.data);
        setState(() {
          request = response.data;
        });

        print('buses fetched');
      } else {
        print('fetching failed');
      }
    } catch (e) {
      print(e);
    }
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
                  physics: ScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Card(
                        child: ListTile(
                          title: Padding(
                            padding: const EdgeInsets.only(top: 8, bottom: 5),
                            child: Text('St Name'),
                          ),
                          leading: Icon(
                            Icons.bus_alert_sharp,
                            color: const Color.fromARGB(255, 91, 148, 195),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Ph No'),
                              SizedBox(height: 10),
                              Text('Ad No'),
                              SizedBox(height: 10),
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
