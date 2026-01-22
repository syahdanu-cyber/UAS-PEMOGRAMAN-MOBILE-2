// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../../utils/page_transitions.dart';
import '../order/order_tracking_screen.dart';

class CheckoutScreen extends StatefulWidget {
  final double total;
  final List<Map<String, dynamic>> items;

  const CheckoutScreen({
    super.key,
    required this.total,
    required this.items,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _selectedPaymentMethod = 0;
  String _selectedAddress = 'Home';

  final List<Map<String, dynamic>> _addresses = [
    {
      'type': 'Home',
      'address': '123 Main Street, Apartment 4B, City Name, State 12345',
      'icon': Icons.home,
    },
    {
      'type': 'Office',
      'address': '456 Business Ave, Floor 10, City Name, State 12345',
      'icon': Icons.business,
    },
  ];

  final List<Map<String, dynamic>> _paymentMethods = [
    {
      'name': 'Credit Card',
      'subtitle': '**** **** **** 1234',
      'icon': Icons.credit_card,
    },
    {
      'name': 'PayPal',
      'subtitle': 'user@email.com',
      'icon': Icons.account_balance_wallet,
    },
    {
      'name': 'Cash on Delivery',
      'subtitle': 'Pay when you receive',
      'icon': Icons.money,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Delivery Address'),
            const SizedBox(height: 15),
            _buildAddressSection(),
            const SizedBox(height: 25),
            _buildSectionTitle('Payment Method'),
            const SizedBox(height: 15),
            _buildPaymentMethods(),
            const SizedBox(height: 25),
            _buildSectionTitle('Order Summary'),
            const SizedBox(height: 15),
            _buildOrderSummary(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomSheet: _buildBottomSheet(),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildAddressSection() {
    return Column(
      children: _addresses.map((address) {
        final isSelected = _selectedAddress == address['type'];
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedAddress = address['type'];
            });
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: isSelected ? AppColors.primaryOrange : Colors.grey[300]!,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.lightOrange : AppColors.lightGrey,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    address['icon'],
                    color: isSelected ? AppColors.primaryOrange : Colors.grey,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        address['type'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        address['address'],
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Radio(
                  value: address['type'],
                  groupValue: _selectedAddress,
                  fillColor: WidgetStateProperty.all(AppColors.primaryOrange),
                  onChanged: (value) {
                    setState(() {
                      _selectedAddress = value.toString();
                    });
                  },
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPaymentMethods() {
    return Column(
      children: List.generate(_paymentMethods.length, (index) {
        final method = _paymentMethods[index];
        final isSelected = _selectedPaymentMethod == index;
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedPaymentMethod = index;
            });
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: isSelected ? AppColors.primaryOrange : Colors.grey[300]!,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.lightOrange : AppColors.lightGrey,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    method['icon'],
                    color: isSelected ? AppColors.primaryOrange : Colors.grey,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        method['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        method['subtitle'],
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Radio(
                  value: index,
                  groupValue: _selectedPaymentMethod,
                  fillColor: WidgetStateProperty.all(AppColors.primaryOrange),
                  onChanged: (value) {
                    setState(() {
                      _selectedPaymentMethod = value as int;
                    });
                  },
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildOrderSummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          ...widget.items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '${item['quantity']}x ${item['name']}',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ),
                Text('\$${(item['price'] * item['quantity']).toStringAsFixed(2)}'),
              ],
            ),
          )),
          const Divider(),
          _buildSummaryRow('Subtotal', '\$${(widget.total + 3.00).toStringAsFixed(2)}'),
          _buildSummaryRow('Delivery Fee', '\$2.00'),
          _buildSummaryRow('Discount', '-\$5.00', isGreen: true),
          const Divider(),
          _buildSummaryRow('Total', '\$${widget.total.toStringAsFixed(2)}', isBold: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isGreen = false, bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 16 : 14,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: isGreen ? AppColors.green : (isBold ? AppColors.primaryOrange : Colors.black),
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 18 : 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSheet() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushReplacement(
            context,
            ZoomPageRoute(page: const OrderTrackingScreen()),
          );
        },
        child: Text('Place Order - \$${widget.total.toStringAsFixed(2)}'),
      ),
    );
  }
}
