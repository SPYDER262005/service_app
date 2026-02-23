import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final List<Map<String, String>> notifications = [
      {
        "title": "Booking confirmed",
        "body": "Your booking for Home Cleaning is confirmed.",
        "time": "2 mins ago",
        "icon": "check_circle_rounded",
      },
      {
        "title": "New Promotion!",
        "body": "Get 20% off on your next repair service.",
        "time": "1 hour ago",
        "icon": "local_offer_rounded",
      },
      {
        "title": "System Update",
        "body": "We have improved our live tracking feature.",
        "time": "5 hours ago",
        "icon": "system_update_rounded",
      },
      {
        "title": "Payment Received",
        "body": "Payment of ₹450 for Electric Service received successfully.",
        "time": "1 day ago",
        "icon": "payment_rounded",
      },
      {
        "title": "New Service: Pet Grooming",
        "body":
            "We now offer professional pet grooming services at your doorstep!",
        "time": "2 days ago",
        "icon": "pets_rounded",
      },
      {
        "title": "Rate your provider",
        "body": "Please rate your experience with Rajesh Kumar.",
        "time": "3 days ago",
        "icon": "star_rounded",
      },
      {
        "title": "Weekend Special Offer",
        "body": "Flat 15% off on all Cleaning services this weekend.",
        "time": "4 days ago",
        "icon": "local_offer_rounded",
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: notifications.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.notifications_off_outlined,
                    size: 64,
                    color: theme.colorScheme.onSurface.withOpacity(0.2),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "No notifications yet",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notif = notifications[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _getIcon(notif['icon']!),
                        color: theme.colorScheme.primary,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      notif['title']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(notif['body']!),
                        const SizedBox(height: 4),
                        Text(notif['time']!, style: theme.textTheme.labelSmall),
                      ],
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }

  IconData _getIcon(String iconName) {
    switch (iconName) {
      case 'check_circle_rounded':
        return Icons.check_circle_rounded;
      case 'local_offer_rounded':
        return Icons.local_offer_rounded;
      case 'system_update_rounded':
        return Icons.system_update_rounded;
      case 'payment_rounded':
        return Icons.payment_rounded;
      case 'pets_rounded':
        return Icons.pets_rounded;
      case 'star_rounded':
        return Icons.star_rounded;
      default:
        return Icons.notifications_rounded;
    }
  }
}
