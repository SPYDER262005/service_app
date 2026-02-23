import 'package:flutter/material.dart';
import '../models/service_data.dart';
import '../widgets/app_avatar.dart';

class MyStaffScreen extends StatelessWidget {
  const MyStaffScreen({super.key});

  List<Map<String, dynamic>> _loadStaff() {
    final services = ServicesDatabase.getAllServices();
    final List<Map<String, dynamic>> staff = [];

    for (var service in services) {
      for (var provider in service.providers) {
        // Calculate estimated monthly earnings based on hourly rate
        final estimatedEarnings =
            provider.pricePerHour * 8 * 22; // 8 hours * 22 days

        staff.add({
          'name': provider.name,
          'role': '${service.categoryTitle} Specialist',
          'department': service.categoryTitle,
          'rating': provider.rating,
          'earnings': estimatedEarnings,
          'image': provider.imageUrl,
        });
      }
    }
    // Sort by earnings for visual hierarchy
    staff.sort(
      (a, b) => (b['earnings'] as int).compareTo(a['earnings'] as int),
    );
    return staff;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final staff = _loadStaff();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Staff'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: staff.length,
        itemBuilder: (context, index) {
          final person = staff[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      AppAvatar(radius: 28, imageUrl: person['image']),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              person['name'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              '${person['role']} • ${person['department']}',
                              style: TextStyle(
                                color: theme.colorScheme.onSurface.withOpacity(
                                  0.6,
                                ),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildInfoChip(
                        theme,
                        Icons.star_rounded,
                        '${person['rating']} Rating',
                        Colors.amber,
                      ),
                      _buildInfoChip(
                        theme,
                        Icons.currency_rupee_rounded,
                        '₹${person['earnings']}/mo',
                        Colors.green,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoChip(
    ThemeData theme,
    IconData icon,
    String label,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
