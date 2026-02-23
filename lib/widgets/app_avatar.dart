import 'package:flutter/material.dart';

class AppAvatar extends StatelessWidget {
  final String? imageUrl;
  final double radius;
  final IconData? fallbackIcon;

  const AppAvatar({
    super.key,
    this.imageUrl,
    this.radius = 24,
    this.fallbackIcon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Check if it's a valid URL
    bool isUrl =
        imageUrl != null &&
        (imageUrl!.startsWith('http') || imageUrl!.startsWith('https'));

    if (imageUrl != null && !isUrl) {
      // It's a local placeholder ID (e.g. "avatar_1")
      // Generate a consistent color based on the string
      final int hash = imageUrl!.hashCode;
      final Color color = Colors.primaries[hash % Colors.primaries.length];

      return Container(
        width: radius * 2,
        height: radius * 2,
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          shape: BoxShape.circle,
          border: Border.all(color: color.withOpacity(0.5), width: 2),
        ),
        child: Center(
          child: Icon(Icons.person_rounded, size: radius * 1.2, color: color),
        ),
      );
    }

    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withOpacity(0.1),
        shape: BoxShape.circle,
        border: Border.all(color: theme.colorScheme.outlineVariant, width: 2),
      ),
      clipBehavior: Clip.antiAlias,
      child: isUrl
          ? Image.network(
              imageUrl!,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return _buildPlaceholder(theme);
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: SizedBox(
                    width: radius,
                    height: radius,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  ),
                );
              },
            )
          : _buildPlaceholder(theme),
    );
  }

  Widget _buildPlaceholder(ThemeData theme) {
    return Center(
      child: Icon(
        fallbackIcon ?? Icons.person_rounded,
        size: radius * 1.2,
        color: theme.colorScheme.primary,
      ),
    );
  }
}
