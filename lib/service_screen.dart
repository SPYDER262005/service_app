import 'package:flutter/material.dart';
import 'service_card.dart';
import 'custom_bar.dart';

class ServiceScreen extends StatelessWidget {
  const ServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final isTablet = MediaQuery.of(context).size.width > 600 && MediaQuery.of(context).size.width <= 900;

    final List<Map<String, dynamic>> services = [
      {'title': 'Security', 'icon': Icons.security_rounded, 'color': const Color(0xFF3F51B5)},
      {'title': 'Cleaning', 'icon': Icons.cleaning_services_rounded, 'color': const Color(0xFF00BCD4)},
      {'title': 'Repair', 'icon': Icons.home_repair_service_rounded, 'color': const Color(0xFFCDDC39)},
      {'title': 'Plumbing', 'icon': Icons.plumbing_rounded, 'color': const Color(0xFF2196F3)},
      {'title': 'Electric', 'icon': Icons.electrical_services_rounded, 'color': const Color(0xFF673AB7)},
      {'title': 'Gardening', 'icon': Icons.yard_rounded, 'color': const Color(0xFF4CAF50)},
      {'title': 'Painting', 'icon': Icons.format_paint_rounded, 'color': const Color(0xFFE91E63)},
      {'title': 'Laundry', 'icon': Icons.local_laundry_service_rounded, 'color': const Color(0xFF009688)},
    ];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: const CustomBar(title: "Explore Services"),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        physics: const BouncingScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isDesktop ? 4 : (isTablet ? 3 : 2),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.85,
        ),
        itemCount: services.length,
        itemBuilder: (context, index) {
          final service = services[index];
          return ServiceCard(
            title: service['title'],
            icon: service['icon'],
            color: service['color'],
          );
        },
      ),
    );
  }
}
