import 'package:flutter/material.dart';

class BusinessAnalyticsScreen extends StatefulWidget {
  const BusinessAnalyticsScreen({super.key});

  @override
  State<BusinessAnalyticsScreen> createState() =>
      _BusinessAnalyticsScreenState();
}

class _BusinessAnalyticsScreenState extends State<BusinessAnalyticsScreen> {
  String _selectedPeriod = 'Month';
  String _selectedMonth = 'October';
  String _selectedYear = '2023';

  final List<String> _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  final List<String> _years = ['2022', '2023', '2024', '2025'];

  final Map<String, dynamic> _periodData = {
    'Week': {
      'revenue': '₹12,450',
      'growth': '+2.5%',
      'isPositive': true,
      'avgBooking': '₹850',
      'avgBookingChange': '+1.2%',
      'customerRate': '65%',
      'customerRateChange': '-0.5%',
      'completionRate': '98%',
      'completionRateChange': '+0.5%',
      'responseTime': '12min',
      'responseTimeChange': '-10%',
      'topServices': [
        {
          'rank': '1',
          'name': 'Cleaning',
          'revenue': '₹4,200',
          'color': Colors.blue,
          'percent': 35,
        },
        {
          'rank': '2',
          'name': 'Plumbing',
          'revenue': '₹3,500',
          'color': Colors.cyan,
          'percent': 28,
        },
        {
          'rank': '3',
          'name': 'Electric',
          'revenue': '₹2,800',
          'color': Colors.orange,
          'percent': 22,
        },
        {
          'rank': '4',
          'name': 'Repair',
          'revenue': '₹1,950',
          'color': Colors.amber,
          'percent': 15,
        },
      ],
      'insights': {
        'new': '12',
        'repeat': '45',
        'rating': '4.8⭐',
        'reviews': '32',
      },
    },
    'Month': {
      'revenue': '₹2,45,800',
      'growth': '+12.5%',
      'isPositive': true,
      'avgBooking': '₹1,245',
      'avgBookingChange': '+8.2%',
      'customerRate': '86%',
      'customerRateChange': '+3.1%',
      'completionRate': '94%',
      'completionRateChange': '+2.4%',
      'responseTime': '15min',
      'responseTimeChange': '-5.2%',
      'topServices': [
        {
          'rank': '1',
          'name': 'Electric',
          'revenue': '₹58,400',
          'color': Colors.purple,
          'percent': 28,
        },
        {
          'rank': '2',
          'name': 'Security',
          'revenue': '₹52,200',
          'color': Colors.indigo,
          'percent': 24,
        },
        {
          'rank': '3',
          'name': 'Plumbing',
          'revenue': '₹45,600',
          'color': Colors.blue,
          'percent': 21,
        },
        {
          'rank': '4',
          'name': 'Painting',
          'revenue': '₹38,900',
          'color': Colors.pink,
          'percent': 18,
        },
      ],
      'insights': {
        'new': '42',
        'repeat': '156',
        'rating': '4.7⭐',
        'reviews': '189',
      },
    },
    'Year': {
      'revenue': '₹28,50,000',
      'growth': '+18.5%',
      'isPositive': true,
      'avgBooking': '₹1,450',
      'avgBookingChange': '+12.5%',
      'customerRate': '78%',
      'customerRateChange': '+5.2%',
      'completionRate': '92%',
      'completionRateChange': '+1.8%',
      'responseTime': '14min',
      'responseTimeChange': '-8.5%',
      'topServices': [
        {
          'rank': '1',
          'name': 'Security',
          'revenue': '₹8,50,000',
          'color': Colors.indigo,
          'percent': 30,
        },
        {
          'rank': '2',
          'name': 'Electric',
          'revenue': '₹7,20,000',
          'color': Colors.purple,
          'percent': 25,
        },
        {
          'rank': '3',
          'name': 'Plumbing',
          'revenue': '₹6,40,000',
          'color': Colors.blue,
          'percent': 22,
        },
        {
          'rank': '4',
          'name': 'Cleaning',
          'revenue': '₹5,10,000',
          'color': Colors.green,
          'percent': 18,
        },
      ],
      'insights': {
        'new': '540',
        'repeat': '1,250',
        'rating': '4.8⭐',
        'reviews': '2,400',
      },
    },
  };

  final List<Map<String, dynamic>> _recentActivities = [
    {
      'service': 'Deep Cleaning',
      'amount': '₹4,500',
      'date': 'Today, 10:30 AM',
      'status': 'Completed',
    },
    {
      'service': 'AC Repair',
      'amount': '₹1,200',
      'date': 'Yesterday, 2:15 PM',
      'status': 'Completed',
    },
    {
      'service': 'Painting (Living Room)',
      'amount': '₹8,500',
      'date': 'Yesterday, 11:00 AM',
      'status': 'Completed',
    },
    {
      'service': 'Plambing Checkup',
      'amount': '₹500',
      'date': '2 Days ago',
      'status': 'Completed',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final data = _periodData[_selectedPeriod];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Business Analytics'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download_rounded),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Downloading analytics report...'),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Period Selector
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildPeriodChip('Week', theme),
                        _buildPeriodChip('Month', theme),
                        _buildPeriodChip('Year', theme),
                      ],
                    ),
                    const SizedBox(height: 16),
                    if (_selectedPeriod == 'Month')
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              value: _selectedMonth,
                              decoration: const InputDecoration(
                                labelText: 'Select Month',
                                border: OutlineInputBorder(),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                              ),
                              items: _months
                                  .map(
                                    (m) => DropdownMenuItem(
                                      value: m,
                                      child: Text(m),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (val) =>
                                  setState(() => _selectedMonth = val!),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              value: _selectedYear,
                              decoration: const InputDecoration(
                                labelText: 'Select Year',
                                border: OutlineInputBorder(),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                              ),
                              items: _years
                                  .map(
                                    (y) => DropdownMenuItem(
                                      value: y,
                                      child: Text(y),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (val) =>
                                  setState(() => _selectedYear = val!),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Revenue Overview
            Text(
              'Revenue Overview',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total Revenue',
                              style: TextStyle(
                                color: theme.colorScheme.onSurface.withOpacity(
                                  0.6,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              data['revenue'],
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(
                                  data['isPositive']
                                      ? Icons.trending_up_rounded
                                      : Icons.trending_down_rounded,
                                  color: data['isPositive']
                                      ? Colors.green
                                      : Colors.red,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${data['growth']} from last period',
                                  style: TextStyle(
                                    color: data['isPositive']
                                        ? Colors.green
                                        : Colors.red,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Key Metrics
            Text(
              'Key Metrics',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    theme,
                    'Avg Booking Value',
                    data['avgBooking'],
                    Icons.currency_rupee_rounded,
                    Colors.blue,
                    data['avgBookingChange'],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMetricCard(
                    theme,
                    'Customer Rate',
                    data['customerRate'],
                    Icons.people_rounded,
                    Colors.purple,
                    data['customerRateChange'],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    theme,
                    'Completion Rate',
                    data['completionRate'],
                    Icons.check_circle_rounded,
                    Colors.green,
                    data['completionRateChange'],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMetricCard(
                    theme,
                    'Response Time',
                    data['responseTime'],
                    Icons.access_time_rounded,
                    Colors.orange,
                    data['responseTimeChange'],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Top Performing Services
            Text(
              'Top Performing Services',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Column(
                children: [
                  for (var service in data['topServices']) ...[
                    _buildServiceTile(
                      theme,
                      service['rank'],
                      service['name'],
                      service['revenue'],
                      service['color'],
                      service['percent'],
                    ),
                    if (service != data['topServices'].last)
                      const Divider(height: 1),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Customer Insights
            Text(
              'Customer Insights',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildInsightRow(
                      theme,
                      'New Customers',
                      data['insights']['new'],
                      Icons.person_add_rounded,
                    ),
                    const SizedBox(height: 16),
                    _buildInsightRow(
                      theme,
                      'Repeat Customers',
                      data['insights']['repeat'],
                      Icons.repeat_rounded,
                    ),
                    const SizedBox(height: 16),
                    _buildInsightRow(
                      theme,
                      'Avg Rating',
                      data['insights']['rating'],
                      Icons.star_rounded,
                    ),
                    const SizedBox(height: 16),
                    _buildInsightRow(
                      theme,
                      'Total Reviews',
                      data['insights']['reviews'],
                      Icons.rate_review_rounded,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Recent Activities
            Text(
              'Recent Activities',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Column(
                children: [
                  for (var activity in _recentActivities) ...[
                    _buildRecentActivityItem(theme, activity),
                    if (activity != _recentActivities.last)
                      const Divider(height: 1),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodChip(String label, ThemeData theme) {
    final isSelected = _selectedPeriod == label;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) setState(() => _selectedPeriod = label);
      },
      selectedColor: theme.colorScheme.primary,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : theme.colorScheme.onSurface,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildMetricCard(
    ThemeData theme,
    String title,
    String value,
    IconData icon,
    Color color,
    String change,
  ) {
    final isPositive = change.startsWith('+');
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              change,
              style: TextStyle(
                fontSize: 11,
                color: isPositive ? Colors.green : Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceTile(
    ThemeData theme,
    String rank,
    String service,
    String revenue,
    Color color,
    int percentage,
  ) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.1),
        child: Text(
          rank,
          style: TextStyle(color: color, fontWeight: FontWeight.bold),
        ),
      ),
      title: Text(service, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text('$percentage% of total revenue'),
      trailing: Text(
        revenue,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }

  Widget _buildInsightRow(
    ThemeData theme,
    String label,
    String value,
    IconData icon,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: theme.colorScheme.primary, size: 20),
            const SizedBox(width: 12),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildRecentActivityItem(
    ThemeData theme,
    Map<String, dynamic> activity,
  ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
        child: Icon(
          Icons.receipt_long_rounded,
          color: theme.colorScheme.primary,
        ),
      ),
      title: Text(
        activity['service'],
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(activity['date']),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            activity['amount'],
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Text(
            activity['status'],
            style: TextStyle(color: Colors.green, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
