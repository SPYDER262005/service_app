import 'package:flutter/material.dart';
import '../bookings_manager.dart';
import '../widgets/app_avatar.dart';

class PaymentScreen extends StatefulWidget {
  final String serviceTitle;
  final IconData serviceIcon;
  final DateTime bookingDate;
  final String bookingTime;
  final String? providerName;
  final String? providerImage;

  const PaymentScreen({
    super.key,
    required this.serviceTitle,
    required this.serviceIcon,
    required this.bookingDate,
    required this.bookingTime,
    this.providerName,
    this.providerImage,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedMethod = "card";

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Payment")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Service Details", style: theme.textTheme.titleLarge),
            const SizedBox(height: 16),
            _buildServiceBrief(theme),
            const SizedBox(height: 32),
            Text("Special Instructions", style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            const TextField(
              maxLines: 2,
              decoration: InputDecoration(
                hintText: "Add personal attention notes or special requests...",
                prefixIcon: Icon(Icons.note_add_rounded),
              ),
            ),
            const SizedBox(height: 32),
            Text("Summary", style: theme.textTheme.titleLarge),
            const SizedBox(height: 16),
            _buildSummaryCard(theme),
            const SizedBox(height: 32),
            Text("Payment Method", style: theme.textTheme.titleLarge),
            const SizedBox(height: 16),
            _buildPaymentOption(
              theme,
              "card",
              "Credit / Debit Card",
              Icons.credit_card_rounded,
            ),
            _buildPaymentOption(
              theme,
              "upi",
              "UPI / Google Pay",
              Icons.account_balance_wallet_rounded,
            ),
            _buildPaymentOption(
              theme,
              "cash",
              "Cash after service",
              Icons.payments_rounded,
            ),
            const SizedBox(height: 32),
            if (_selectedMethod == "card") _buildCardFields(theme),
            const SizedBox(height: 100),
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
            BookingsManager.instance.addBooking(
              title: widget.serviceTitle,
              icon: widget.serviceIcon,
              date: widget.bookingDate,
              time: widget.bookingTime,
              providerName:
                  widget.providerName ?? "Best Available Professional",
            );

            _showSuccessDialog(context);
          },
          child: const Text("Pay \$45.00"),
        ),
      ),
    );
  }

  Widget _buildServiceBrief(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          AppAvatar(radius: 24, imageUrl: widget.providerImage),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.serviceTitle,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  "Provider: ${widget.providerName ?? 'Best Available Professional'}",
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Icon(widget.serviceIcon, color: theme.colorScheme.primary),
        ],
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_rounded,
                color: Colors.white,
                size: 40,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "Booking Successful!",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            const SizedBox(height: 12),
            const Text(
              "Your professional will arrive at the scheduled time.",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text("Back to Home"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildSummaryRow("Service Fee", "\$40.00"),
            const SizedBox(height: 12),
            _buildSummaryRow("Platform Fee", "\$2.00"),
            const SizedBox(height: 12),
            _buildSummaryRow("Tax", "\$3.00"),
            const Divider(height: 32),
            _buildSummaryRow("Total", "\$45.00", isTotal: true),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            fontSize: isTotal ? 18 : 14,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            fontSize: isTotal ? 18 : 14,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentOption(
    ThemeData theme,
    String id,
    String title,
    IconData icon,
  ) {
    final isSelected = _selectedMethod == id;
    return GestureDetector(
      onTap: () => setState(() => _selectedMethod = id),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? theme.colorScheme.primary
                : theme.colorScheme.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? theme.colorScheme.primary : Colors.grey,
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const Spacer(),
            if (isSelected)
              Icon(
                Icons.check_circle_rounded,
                color: theme.colorScheme.primary,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardFields(ThemeData theme) {
    return Column(
      children: [
        const TextField(
          decoration: InputDecoration(
            hintText: "Card Number",
            prefixIcon: Icon(Icons.credit_card),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Expanded(
              child: TextField(decoration: InputDecoration(hintText: "MM/YY")),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: TextField(decoration: InputDecoration(hintText: "CVV")),
            ),
          ],
        ),
      ],
    );
  }
}
