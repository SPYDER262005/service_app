import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Support"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildSupportOption(
            theme,
            "Chat with us",
            "Get instant help from our team",
            Icons.chat_bubble_outline_rounded,
            Colors.blue,
          ),
          _buildSupportOption(
            theme,
            "Email Support",
            "Send us a detailed message",
            Icons.email_outlined,
            Colors.orange,
          ),
          _buildSupportOption(
            theme,
            "FAQ",
            "Find answers to common questions",
            Icons.help_outline_rounded,
            Colors.green,
          ),
          _buildSupportOption(
            theme,
            "Call Support",
            "Talk to a customer representative",
            Icons.phone_outlined,
            Colors.purple,
          ),
          const SizedBox(height: 32),
          Text("Recent Tickets", style: theme.textTheme.titleLarge),
          const SizedBox(height: 16),
          _buildTicketItem(theme, "Payment Issue", "Processing", "Jan 24, 2024"),
          _buildTicketItem(theme, "Profile Update", "Resolved", "Jan 20, 2024"),
        ],
      ),
    );
  }

  Widget _buildSupportOption(ThemeData theme, String title, String subtitle, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        onTap: () {
          // Placeholder action
        },
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }

  Widget _buildTicketItem(ThemeData theme, String title, String status, String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: status == "Resolved" ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: status == "Resolved" ? Colors.green : Colors.orange,
                fontWeight: FontWeight.bold,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
