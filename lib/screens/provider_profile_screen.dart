import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/app_avatar.dart';
import 'booking_calendar_screen.dart';

class ProviderProfileScreen extends StatelessWidget {
  final String name;
  final String category;
  final double rating;
  final String imagePath;

  const ProviderProfileScreen({
    super.key,
    required this.name,
    required this.category,
    required this.rating,
    this.imagePath = 'avatar_provider_main',
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: _buildHeaderImage(theme, imagePath),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: theme.textTheme.displayLarge?.copyWith(
                              fontSize: 28,
                            ),
                          ),
                          Text(
                            category,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.accent.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: Colors.orange,
                              size: 20,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              rating.toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildStatRow(theme),
                  const SizedBox(height: 32),
                  Text("About", style: theme.textTheme.titleLarge),
                  const SizedBox(height: 12),
                  Text(
                    "Professional $category with over 5 years of experience. Providing top-notch services with a focus on quality and customer satisfaction.",
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 32),
                  Text("Reviews", style: theme.textTheme.titleLarge),
                  const SizedBox(height: 16),
                  _buildReviewItem(
                    theme,
                    "John Doe",
                    "Excellent work! Very professional and on time.",
                  ),
                  _buildReviewItem(
                    theme,
                    "Sarah Smith",
                    "Highly recommended for cleaning services.",
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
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
                  serviceTitle: category,
                  serviceIcon:
                      Icons.home_repair_service_rounded, // Fallback icon
                  providerName: name,
                  providerImage: imagePath,
                ),
              ),
            );
          },
          child: const Text("Book Now"),
        ),
      ),
    );
  }

  Widget _buildStatRow(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildStatItem(theme, "120+", "Jobs Done"),
        _buildStatItem(theme, "4.9", "Rating"),
        _buildStatItem(theme, "5 yrs", "Experience"),
      ],
    );
  }

  Widget _buildStatItem(ThemeData theme, String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
        Text(label, style: theme.textTheme.labelLarge),
      ],
    );
  }

  Widget _buildReviewItem(ThemeData theme, String name, String comment) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppAvatar(radius: 16, imageUrl: 'avatar_review_user'),
              const SizedBox(width: 12),
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Text(comment, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }

  Widget _buildHeaderImage(ThemeData theme, String imagePath) {
    // Check if it's a URL
    if (imagePath.startsWith('http')) {
      return Image.network(
        imagePath,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: theme.colorScheme.primary.withOpacity(0.1),
            child: Icon(
              Icons.person_rounded,
              size: 100,
              color: theme.colorScheme.primary,
            ),
          );
        },
      );
    }

    // Fallback for local ID - Generate consistent color
    final int hash = imagePath.hashCode;
    final Color color = Colors.primaries[hash % Colors.primaries.length];

    return Container(
      color: color.withOpacity(0.2),
      child: Center(child: Icon(Icons.person_rounded, size: 100, color: color)),
    );
  }
}
