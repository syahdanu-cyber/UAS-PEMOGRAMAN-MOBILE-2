import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _orderUpdates = true;
  bool _promotions = true;
  bool _newRestaurants = false;
  bool _appUpdates = true;
  bool _emailNotifications = false;
  bool _smsNotifications = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Push Notifications',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            _buildNotificationTile(
              title: 'Order Updates',
              subtitle: 'Get notified about your order status',
              value: _orderUpdates,
              onChanged: (value) => setState(() => _orderUpdates = value),
            ),
            _buildNotificationTile(
              title: 'Promotions & Offers',
              subtitle: 'Receive special deals and discounts',
              value: _promotions,
              onChanged: (value) => setState(() => _promotions = value),
            ),
            _buildNotificationTile(
              title: 'New Restaurants',
              subtitle: 'Know when new restaurants are added',
              value: _newRestaurants,
              onChanged: (value) => setState(() => _newRestaurants = value),
            ),
            _buildNotificationTile(
              title: 'App Updates',
              subtitle: 'Get notified about new features',
              value: _appUpdates,
              onChanged: (value) => setState(() => _appUpdates = value),
            ),
            const SizedBox(height: 30),
            const Text(
              'Other Notifications',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            _buildNotificationTile(
              title: 'Email Notifications',
              subtitle: 'Receive updates via email',
              value: _emailNotifications,
              onChanged: (value) => setState(() => _emailNotifications = value),
            ),
            _buildNotificationTile(
              title: 'SMS Notifications',
              subtitle: 'Receive updates via SMS',
              value: _smsNotifications,
              onChanged: (value) => setState(() => _smsNotifications = value),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SwitchListTile(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(color: Colors.grey[600], fontSize: 12),
        ),
        value: value,
        onChanged: onChanged,
        activeThumbColor: AppColors.primaryOrange,
      ),
    );
  }
}
