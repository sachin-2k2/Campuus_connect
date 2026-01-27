import 'package:campusconnect/student/register.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:file_saver/file_saver.dart';
import 'package:campusconnect/student/login.dart';

class BillPage extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;
  final double totalAmount;

  const BillPage({
    super.key,
    required this.cartItems,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    double tax = totalAmount * 0.05;
    double finalTotal = totalAmount + tax;
    int totalItems = cartItems.fold<int>(
      0,
      (sum, item) => sum + (item['quantity'] as int),
    );

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 218, 243, 236),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 218, 243, 236),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Bill Receipt",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Center(
                child: Image.asset(
                  'assets/images/logo1.png',
                  width: 80,
                  height: 80,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                "ORDER BILL",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                "$totalItems item(s) in order",
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 5,
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              if (cartItems.isNotEmpty)
                                Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "Items",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.grey.shade700,
                                          ),
                                        ),
                                        Text(
                                          "Qty × Price",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.grey.shade700,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 15),
                                    Column(
                                      children: cartItems.map((item) {
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 12),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                flex: 2,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      item['name'],
                                                      style: const TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 2),
                                                    Text(
                                                      "₹${item['price']} each",
                                                      style: TextStyle(
                                                        fontSize: 11,
                                                        color: Colors
                                                            .grey.shade600,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                flex: 1,
                                                child: Text(
                                                  "${item['quantity']} × ₹${item['price']}",
                                                  textAlign: TextAlign.center,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 1,
                                                child: Text(
                                                  "₹${item['total'].toStringAsFixed(2)}",
                                                  textAlign: TextAlign.right,
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.bold,
                                                    color: Color.fromARGB(
                                                        255, 70, 136, 190),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                    const SizedBox(height: 20),
                                    Container(
                                        height: 1,
                                        color: Colors.grey.shade300),
                                    const SizedBox(height: 20),
                                  ],
                                ),
                              _buildAmountRow("Subtotal:",
                                  "₹${totalAmount.toStringAsFixed(2)}"),
                              const SizedBox(height: 15),
                              _buildAmountRow("Tax (5%):",
                                  "₹${tax.toStringAsFixed(2)}"),
                              const SizedBox(height: 25),
                              Container(
                                  height: 1,
                                  color: Colors.grey.shade300),
                              const SizedBox(height: 25),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "TOTAL:",
                                    style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    "₹${finalTotal.toStringAsFixed(2)}",
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Color.fromARGB(
                                          255, 70, 136, 190),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        _showPaymentMethodDialog(context, finalTotal);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color.fromARGB(255, 70, 136, 190),
                        padding:
                            const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        "PAY ₹${finalTotal.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        "CANCEL ORDER",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.red.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAmountRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        Text(value,
            style:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }

  void _showPaymentMethodDialog(BuildContext context, double finalTotal) {
    String selectedMethod = "Card";

    final TextEditingController cardNumberController =
        TextEditingController();
    final TextEditingController expiryMonthController =
        TextEditingController();
    final TextEditingController expiryYearController =
        TextEditingController();
    final TextEditingController cvvController = 
        TextEditingController();
    final TextEditingController upiController = 
        TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text("Select Payment Method"),
              content: SingleChildScrollView(
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      RadioListTile(
        value: "Card",
        groupValue: selectedMethod,
        title: const Text("Credit / Debit Card"),
        activeColor: Colors.blue,
        onChanged: (value) =>
            setState(() => selectedMethod = value!),
      ),
      RadioListTile(
        value: "UPI",
        groupValue: selectedMethod,
        title: const Text("UPI"),
        activeColor: Colors.blue,
        onChanged: (value) =>
            setState(() => selectedMethod = value!),
      ),
      const SizedBox(height: 15),

      // CARD INPUT UI
      if (selectedMethod == "Card") ...[
        TextField(
          controller: cardNumberController,
          keyboardType: TextInputType.number,
          maxLength: 16,
          decoration: const InputDecoration(
            labelText: "Card Number",
            hintText: "1234 5678 9012 3456",
            prefixIcon: Icon(Icons.credit_card),
            border: OutlineInputBorder(),
            counterText: "",
          ),
        ),
        const SizedBox(height: 10),

        Row(
          children: [
            Expanded(
              child: TextField(
                controller: expiryMonthController,
                keyboardType: TextInputType.number,
                maxLength: 2,
                decoration: const InputDecoration(
                  labelText: "MM",
                  border: OutlineInputBorder(),
                  counterText: "",
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: expiryYearController,
                keyboardType: TextInputType.number,
                maxLength: 4,
                decoration: const InputDecoration(
                  labelText: "YYYY",
                  border: OutlineInputBorder(),
                  counterText: "",
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        TextField(
          controller: cvvController,
          keyboardType: TextInputType.number,
          maxLength: 3,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: "CVV",
            prefixIcon: Icon(Icons.lock),
            border: OutlineInputBorder(),
            counterText: "",
          ),
        ),
      ],

      // UPI INPUT UI
      if (selectedMethod == "UPI")
        TextField(
          controller: upiController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: "UPI ID",
            hintText: "example@upi",
            prefixIcon: Icon(Icons.payment),
            border: OutlineInputBorder(),
          ),
        ),
    ],
  ),
),

              actions: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _showPaymentSuccessDialog(
                        context, finalTotal, selectedMethod);
                  },
                  child: const Text("Pay"),
                ),
              ],
            );
          },
        );
      },
    );
  }
  

  void _showPaymentSuccessDialog(
      BuildContext context, double finalTotal, String paymentMethod) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title:
              const Icon(Icons.check_circle, color: Colors.green, size: 60),
          content: const Text("Payment Successful!"),
          actions: [
            ElevatedButton(
              onPressed: () async {
                String? pdfPath = await sendBill(paymentMethod);

                if (!context.mounted) return;
                Navigator.pop(context);

                if (pdfPath != null) {
                  _showDownloadDialog(context, "$baseurl$pdfPath");
                }
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  void _showDownloadDialog(BuildContext context, String pdfUrl) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Download Bill"),
          actions: [
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(context);
                await _downloadPDF(context, pdfUrl);
              },
              child: const Text("Download"),
            ),
          ],
        );
      },
    );
  }

  Future<void> _downloadPDF(BuildContext context, String url) async {
    var response = await Dio().get(
      url,
      options: Options(responseType: ResponseType.bytes),
    );

    await FileSaver.instance.saveAs(
      name: "bill_receipt",
      bytes: response.data,
      fileExtension: "pdf",
      mimeType: MimeType.pdf,
    );
  }

  Future<String?> sendBill(String paymentMethod) async {
    double tax = totalAmount * 0.05;
    double finalTotal = totalAmount + tax;

    Map<String, dynamic> billData = {
      "subtotal": totalAmount,
      "tax": tax,
      "final_total": finalTotal,
      "Payment": paymentMethod,
      "products": cartItems
          .map((item) => {
                "product_id": item['id'],
                "quantity": item['quantity'],
              })
          .toList(),
    };
print(billData);
    final response =
        await Dio().post("$baseurl/booking/$loginid", data: billData);
print(response.data);
    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.data["data"][0]["Bill"];
    }
    return null;
  }
}
