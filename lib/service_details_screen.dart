import 'package:flutter/material.dart';
import 'screens/provider_profile_screen.dart';
import 'screens/booking_calendar_screen.dart';
import 'widgets/app_avatar.dart';
import 'models/service_data.dart';

class ServiceDetailsScreen extends StatelessWidget {
  final String title;
  final IconData icon;

  const ServiceDetailsScreen({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final serviceData = ServicesDatabase.getServiceByCategory(title);

    // Fallback if service data not found
    if (serviceData == null) {
      return Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Center(child: Text("Service not found")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(serviceData.serviceName)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHero(theme, serviceData),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("About this service", style: theme.textTheme.titleLarge),
                  const SizedBox(height: 12),
                  Text(
                    serviceData.description,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Top Providers", style: theme.textTheme.titleLarge),
                      TextButton(
                        onPressed: () {},
                        child: const Text("View All"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...serviceData.providers
                      .map(
                        (provider) => _buildProviderItem(
                          context,
                          theme,
                          provider.name,
                          provider.rating,
                          provider.imageUrl,
                          provider.pricePerHour,
                          serviceData.categoryTitle,
                        ),
                      )
                      .toList(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BookingCalendarScreen(
                  serviceTitle: serviceData.serviceName,
                  serviceIcon: icon,
                ),
              ),
            );
          },
          child: const Text("Quick Booking"),
        ),
      ),
    );
  }

  Widget _buildHero(ThemeData theme, ServiceData serviceData) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withOpacity(0.05),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 64, color: theme.colorScheme.primary),
          ),
          const SizedBox(height: 20),
          Text(
            serviceData.serviceName,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.star_rounded,
                color: theme.colorScheme.tertiary,
                size: 20,
              ),
              const SizedBox(width: 4),
              Text(
                "${serviceData.rating} rating",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 16),
              const Icon(Icons.verified_rounded, color: Colors.blue, size: 20),
              const SizedBox(width: 4),
              Text(
                serviceData.isVerified ? "Verified" : "Unverified",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProviderItem(
    BuildContext context,
    ThemeData theme,
    String name,
    double rating,
    String image,
    int pricePerHour,
    String category,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProviderProfileScreen(
                name: name,
                category: category,
                rating: rating,
                imagePath: image,
              ),
            ),
          );
        },
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: AppAvatar(radius: 28, imageUrl: image),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Row(
          children: [
            Icon(
              Icons.star_rounded,
              color: theme.colorScheme.tertiary,
              size: 16,
            ),
            const SizedBox(width: 4),
            Text(
              rating.toString(),
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(width: 12),
            Text(
              "₹$pricePerHour/hr",
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}
