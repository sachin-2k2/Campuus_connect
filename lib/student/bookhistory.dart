// import 'package:campusconnect/student/login.dart';
// import 'package:campusconnect/student/register.dart';
// import 'package:campusconnect/student/trackbus.dart';
// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:intl/intl.dart'; // For date formatting



// class Booking_History extends StatefulWidget {
//   const Booking_History({super.key});

//   @override
//   State<Booking_History> createState() => _Booking_HistoryState();
// }

// class _Booking_HistoryState extends State<Booking_History> {
//   List<dynamic> history = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     getHistory();
//   }

//   Future<void> getHistory() async {
//     try {
//       final response = await Dio().get('$baseurl/BookingHistory/$loginid');
//       print(response.data);
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         setState(() {
//           history = response.data;
//           isLoading = false;
//         });
//       } else {
//         setState(() => isLoading = false);
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Failed to fetch booking history')),
//         );
//       }
//     } catch (e) {
//       setState(() => isLoading = false);
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Error: $e')));
//     }
//   }

//   String formatDate(String dateString) {
//     try {
//       final date = DateTime.parse(dateString);
//       return DateFormat('dd MMM yyyy').format(date);
//     } catch (_) {
//       return dateString; 
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color.fromARGB(255, 218, 243, 236),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(15.0),
//           child: Column(
//             children: [
//               Center(
//                 child: Image.asset(
//                   'assets/images/logo1.png',
//                   width: 100,
//                   height: 100,
//                 ),
//               ),
//               const SizedBox(height: 10),
//               const Text(
//                 'Campus Connect',
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
//               ),
//               const SizedBox(height: 20),
//               const Text(
//                 'VIEW BOOKINGS',
//                 style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
//               ),
//               const SizedBox(height: 20),
//               Expanded(
//                 child: isLoading
//                     ? const Center(child: CircularProgressIndicator())
//                     : history.isEmpty
//                     ? const Center(
//                         child: Text(
//                           'No booking history found.',
//                           style: TextStyle(fontSize: 16),
//                         ),
//                       )
//                     : ListView.builder(
//                         itemCount: history.length,
//                         itemBuilder: (context, index) {
//                           final item = history[index];
//                           return Padding(
//                             padding: const EdgeInsets.symmetric(vertical: 5.0),
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                               child: ListTile(
//                                 leading: const Icon(
//                                   Icons.bus_alert_sharp,
//                                   color: Color.fromARGB(255, 91, 148, 195),
//                                   size: 30,
//                                 ),
//                                 title: Padding(
//                                   padding: const EdgeInsets.only(
//                                     top: 8,
//                                     bottom: 5,
//                                   ),
//                                   child: Text(
//                                     item['BusName'] ?? 'No Name',
//                                     style: const TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                                 subtitle: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text("Bus No: ${item['BusNo'] ?? 'N/A'}"),
//                                     const SizedBox(height: 3),
//                                     Text("Source: ${item['Source'] ?? 'N/A'}"),
//                                     const SizedBox(height: 3),
//                                     Text(
//                                       "Destination: ${item['destination'] ?? 'N/A'}",
//                                     ),
//                                     const SizedBox(height: 3),
//                                     Text(
//                                       "Date: ${formatDate(item['Date'] ?? '')}",
//                                     ),
//                                     const SizedBox(height: 3),
//                                     Text("Bus ID: ${item['BUSID'] ?? 'N/A'}"),
//                                     const SizedBox(height: 5),
//                                   ],
//                                 ),
//                                 trailing: TextButton(
//                                   onPressed: () {
//                                     Navigator.push(context, MaterialPageRoute(builder: (context) => Track_Bus(bid: item['BUSID'],),));
//                                   },
//                                   child: Text('Track'),
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
