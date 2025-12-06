import 'package:campusconnect/student/register.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'bill.dart';



class View_canteen extends StatefulWidget {
  const View_canteen({super.key});

  @override
  State<View_canteen> createState() => _View_canteenState();
}

class _View_canteenState extends State<View_canteen> {
  List products = [];
  bool isLoading = true;
  Map<int, int> selectedProducts = {};

  @override
  void initState() {
    super.initState();
    getProducts();
  }

  // Fetch Products
  Future<void> getProducts() async {
    try {
      final response = await dio.get("$baseurl/Product_API");
      if (response.statusCode == 200 || response.statusCode == 201) {
        setState(() {
          products = response.data;
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      setState(() => isLoading = false);
      print("Error fetching products: $e");
    }
  }

  // Toggle product selection
  void _toggleProductSelection(int index) {
    setState(() {
      if (selectedProducts.containsKey(index)) {
        selectedProducts.remove(index);
      } else {
        selectedProducts[index] = 1;
      }
    });
  }

  // Update quantity
  void _updateQuantity(int index, int newQty) {
    if (newQty <= 0) {
      setState(() => selectedProducts.remove(index));
    } else {
      setState(() => selectedProducts[index] = newQty);
    }
  }

  // Proceed to checkout
  void _proceedToCheckout() {
    if (selectedProducts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please select at least one product"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    List<Map<String, dynamic>> cartItems = [];
    double totalAmount = 0.0;

    selectedProducts.forEach((index, quantity) {
      final p = products[index];
      double price = (p["Price"] as num).toDouble();
      double itemTotal = price * quantity;

      cartItems.add({
        "id": p["id"],                // Pass product ID
        "name": p["ProductName"],
        "price": price,
        "quantity": quantity,
        "total": itemTotal,
      });

      totalAmount += itemTotal;
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            BillPage(cartItems: cartItems, totalAmount: totalAmount),
      ),
    );
  }

  double get selectedTotal {
    double total = 0.0;
    selectedProducts.forEach((index, qty) {
      total += (products[index]["Price"] as num).toDouble() * qty;
    });
    return total;
  }

  int get totalItems =>
      selectedProducts.values.fold(0, (sum, qty) => sum + qty);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 218, 243, 236),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : products.isEmpty
              ? Center(child: Text("No products available"))
              : SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      children: [
                        Center(
                          child: Image.asset(
                            'assets/images/logo1.png',
                            width: 100,
                            height: 100,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Canteen Products',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        if (selectedProducts.isNotEmpty) _selectedSummary(),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'SELECT PRODUCTS',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  color: Color.fromARGB(255, 70, 136, 190),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Expanded(
                                child: ListView.builder(
                                  itemCount: products.length,
                                  itemBuilder: (context, index) {
                                    final p = products[index];
                                    final isSelected =
                                        selectedProducts.containsKey(index);
                                    final qty = selectedProducts[index] ?? 0;
                                    double price =
                                        (p["Price"] as num).toDouble();

                                    return Card(
                                      elevation: 3,
                                      color: isSelected
                                          ? Colors.blue.shade50
                                          : Colors.white,
                                      child: ListTile(
                                        onTap: () =>
                                            _toggleProductSelection(index),
                                        leading: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: Image.network(
                                            "$baseurl${p['Image']}",
                                            width: 50,
                                            height: 50,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) =>
                                                    Icon(
                                              Icons.fastfood,
                                              size: 40,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ),
                                        title: Text(
                                          p["ProductName"],
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        subtitle: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "₹$price",
                                              style: TextStyle(
                                                color: Colors.green.shade700,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            if (isSelected)
                                              Row(
                                                children: [
                                                  IconButton(
                                                    icon: Icon(Icons.remove),
                                                    onPressed: () =>
                                                        _updateQuantity(
                                                            index, qty - 1),
                                                  ),
                                                  Text(
                                                    qty.toString(),
                                                    style: TextStyle(
                                                        fontSize: 16),
                                                  ),
                                                  IconButton(
                                                    icon: Icon(Icons.add),
                                                    onPressed: () =>
                                                        _updateQuantity(
                                                            index, qty + 1),
                                                  ),
                                                ],
                                              ),
                                          ],
                                        ),
                                        trailing: Text(
                                          isSelected
                                              ? "₹${(price * qty).toStringAsFixed(2)}"
                                              : "Tap to select",
                                          style: TextStyle(
                                            color: isSelected
                                                ? Colors.green
                                                : Colors.grey,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
      floatingActionButton: selectedProducts.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: _proceedToCheckout,
              backgroundColor: Color.fromARGB(255, 70, 136, 190),
              icon: Icon(Icons.shopping_cart_checkout),
              label: Text("Checkout ($totalItems)"),
            )
          : null,
    );
  }

  Widget _selectedSummary() {
    return Container(
      padding: EdgeInsets.all(12),
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Selected Items",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 70, 136, 190),
                ),
              ),
              Text(
                "$totalItems items | Total: ₹${selectedTotal.toStringAsFixed(2)}",
              ),
            ],
          ),
          ElevatedButton(
            onPressed: _proceedToCheckout,
            style: ElevatedButton.styleFrom(
              backgroundColor: Color.fromARGB(255, 70, 136, 190),
            ),
            child: Text("Checkout"),
          ),
        ],
      ),
    );
  }
}
