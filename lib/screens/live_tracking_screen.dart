import 'package:flutter/material.dart';
import '../widgets/app_avatar.dart';

class LiveTrackingScreen extends StatelessWidget {
  final String providerName;

  const LiveTrackingScreen({super.key, this.providerName = "Service Provider"});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Track Service")),
      body: Stack(
        children: [
          // Placeholder for Map
          Container(
            color: theme.colorScheme.primary.withOpacity(0.05),
            child: const Center(
              child: Icon(Icons.map_rounded, size: 100, color: Colors.grey),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildTrackingPanel(theme),
          ),
          Positioned(
            top: 20,
            left: 20,
            right: 20,
            child: _buildStatusCard(theme),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.delivery_dining_rounded,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(width: 16),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Arriving in 15 mins",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  "Provider is on the way",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackingPanel(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const AppAvatar(radius: 28, imageUrl: 'avatar_driver'),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      providerName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star_rounded,
                          color: theme.colorScheme.tertiary,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          "4.9 (120 reviews)",
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  _buildIconAction(theme, Icons.call, Colors.green),
                  const SizedBox(width: 12),
                  _buildIconAction(theme, Icons.message, Colors.blue),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),
          _buildTrackingStep(theme, "Order Confirmed", "10:30 AM", true),
          _buildTrackingStep(theme, "Provider Dispatched", "10:45 AM", true),
          _buildTrackingStep(
            theme,
            "On the Way",
            "Current",
            false,
            isCurrent: true,
          ),
          _buildTrackingStep(
            theme,
            "Service Completed",
            "Target: 11:30 AM",
            false,
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildIconAction(ThemeData theme, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }

  Widget _buildTrackingStep(
    ThemeData theme,
    String title,
    String time,
    bool isDone, {
    bool isCurrent = false,
    bool isLast = false,
  }) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: isDone
                      ? Colors.green
                      : (isCurrent
                            ? theme.colorScheme.primary
                            : Colors.grey[300]),
                  shape: BoxShape.circle,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: isDone ? Colors.green : Colors.grey[300],
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: isCurrent
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: isDone || isCurrent
                          ? theme.colorScheme.onSurface
                          : Colors.grey,
                    ),
                  ),
                  Text(
                    time,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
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
