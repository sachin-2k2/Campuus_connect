import 'package:campusconnect/student/login.dart';
import 'package:campusconnect/student/register.dart';
import 'package:campusconnect/student/trackbus.dart';
import 'package:flutter/material.dart';

class View_bus extends StatefulWidget {
  const View_bus({super.key});

  @override
  State<View_bus> createState() => _View_busState();
}

List<dynamic> buses = [];
Set<int> bookedBusIds = {};

class _View_busState extends State<View_bus> {
  Future<void> get_buses(context) async {
    try {
      final response = await dio.get('$baseurl/Bus_API');
      print(response.data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.data);
        setState(() {
          buses = response.data;
        });

        print('buses fetched');
      } else {
        print('fetching failed');
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> book_bus(int busid, context) async {
    try {
      final response = await dio.post(
        '$baseurl/Bus_Booking_API/$loginid',
        data: {'Busid': busid},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        setState(() {
          bookedBusIds.add(busid); // mark bus as requested
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: const [
                Icon(Icons.check_circle, color: Colors.white),
                SizedBox(width: 10),
                Text(
                  'Book request sent',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            duration: const Duration(seconds: 3),
            elevation: 6,
          ),
        );
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    get_buses(context);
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
                  'VIEW BUS',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
                ),
                SizedBox(height: 30),
                ListView.builder(
                  physics: ScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: buses.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Card(
                        child: ListTile(
                          title: Padding(
                            padding: const EdgeInsets.only(top: 8, bottom: 5),
                            child: Text(
                              '${buses[index]['Source']} to ${buses[index]['destination']}',
                            ),
                          ),
                          leading: Icon(
                            Icons.bus_alert_sharp,
                            color: const Color.fromARGB(255, 91, 148, 195),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(buses[index]['BusNo']),
                              SizedBox(height: 10),
                              Text(buses[index]['BusName']),
                              SizedBox(height: 10),
                            ],
                          ),
                          trailing: bookedBusIds.contains(buses[index]['id'])
                              ? Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    'Requested',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                )
                              : TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            Track_Bus(bid: buses[index]['id']),
                                      ),
                                    );
                                  },
                                  style: TextButton.styleFrom(
                                    backgroundColor: const Color.fromARGB(
                                      255,
                                      70,
                                      136,
                                      190,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: Text(
                                    'Track Bus',
                                    style: TextStyle(color: Colors.white),
                                  ),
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
