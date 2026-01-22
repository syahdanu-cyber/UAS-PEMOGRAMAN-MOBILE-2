import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class VoucherScreen extends StatelessWidget {
  const VoucherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vouchers = [
      {
        'title': '50% OFF for First Order',
        'code': 'FIRST50',
        'minOrder': 20.00,
        'maxDiscount': 15.00,
        'expiry': 'Dec 31, 2025',
        'isUsed': false,
      },
      {
        'title': 'Free Delivery',
        'code': 'FREEDEL',
        'minOrder': 15.00,
        'maxDiscount': 5.00,
        'expiry': 'Jan 15, 2026',
        'isUsed': false,
      },
      {
        'title': '\$5 OFF on Orders Above \$30',
        'code': 'SAVE5',
        'minOrder': 30.00,
        'maxDiscount': 5.00,
        'expiry': 'Jan 10, 2026',
        'isUsed': false,
      },
      {
        'title': '20% OFF Weekend Special',
        'code': 'WEEKEND20',
        'minOrder': 25.00,
        'maxDiscount': 10.00,
        'expiry': 'Dec 29, 2025',
        'isUsed': true,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Vouchers'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildPromoInput(context),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: vouchers.length,
              itemBuilder: (context, index) {
                return _buildVoucherCard(vouchers[index], context);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromoInput(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Enter voucher code',
                border: InputBorder.none,
                hintStyle: TextStyle(color: Colors.grey[500]),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Voucher added successfully!'),
                  backgroundColor: AppColors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(100, 45),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('Apply'),
          ),
        ],
      ),
    );
  }

  Widget _buildVoucherCard(Map<String, dynamic> voucher, BuildContext context) {
    final isUsed = voucher['isUsed'] as bool;

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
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
      child: Row(
        children: [
          Container(
            width: 100,
            height: 130,
            decoration: BoxDecoration(
              color: isUsed ? Colors.grey[300] : AppColors.primaryOrange,
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(15),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.local_offer,
                  color: isUsed ? Colors.grey : Colors.white,
                  size: 40,
                ),
                const SizedBox(height: 5),
                Text(
                  voucher['code'],
                  style: TextStyle(
                    color: isUsed ? Colors.grey : Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    voucher['title'],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: isUsed ? Colors.grey : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Min. order \$${voucher['minOrder'].toStringAsFixed(2)}',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    'Max discount \$${voucher['maxDiscount'].toStringAsFixed(2)}',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Expires: ${voucher['expiry']}',
                        style: TextStyle(
                          color: isUsed ? Colors.grey : AppColors.primaryOrange,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (isUsed)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'Used',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
