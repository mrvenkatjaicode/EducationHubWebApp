import 'package:flutter/material.dart';

class SchoolSubscription {
  final String school;
  final String schoolCode;
  final String plan;
  final String billingCycle;
  final String startDate;
  final String renewalDate;
  final double amount;
  final String status;

  const SchoolSubscription({
    required this.school,
    required this.schoolCode,
    required this.plan,
    required this.billingCycle,
    required this.startDate,
    required this.renewalDate,
    required this.amount,
    required this.status,
  });
}

class SubscriptionsPage extends StatefulWidget {
  const SubscriptionsPage({super.key});

  @override
  State<SubscriptionsPage> createState() => _SubscriptionsPageState();
}

class _SubscriptionsPageState extends State<SubscriptionsPage> {
  final TextEditingController _searchController = TextEditingController();

  String _selectedStatus = 'All';

  final List<SchoolSubscription> _subscriptions = const [
    SchoolSubscription(
      school: 'Green Valley Matric School',
      schoolCode: 'SCH-1001',
      plan: 'Premium',
      billingCycle: 'Yearly',
      startDate: '01 Jan 2026',
      renewalDate: '01 Jan 2027',
      amount: 49999,
      status: 'Active',
    ),
    SchoolSubscription(
      school: 'Bright Future Academy',
      schoolCode: 'SCH-1002',
      plan: 'Standard',
      billingCycle: 'Yearly',
      startDate: '15 Mar 2026',
      renewalDate: '15 Mar 2027',
      amount: 29999,
      status: 'Active',
    ),
    SchoolSubscription(
      school: 'Sunrise International School',
      schoolCode: 'SCH-1003',
      plan: 'Basic',
      billingCycle: 'Monthly',
      startDate: '01 Nov 2026',
      renewalDate: '01 Dec 2026',
      amount: 1499,
      status: 'Expired',
    ),
    SchoolSubscription(
      school: 'Little Stars Public School',
      schoolCode: 'SCH-1004',
      plan: 'Premium',
      billingCycle: 'Yearly',
      startDate: '10 Feb 2026',
      renewalDate: '10 Feb 2027',
      amount: 49999,
      status: 'Cancelled',
    ),
    SchoolSubscription(
      school: 'Oakwood Higher Secondary School',
      schoolCode: 'SCH-1005',
      plan: 'Standard',
      billingCycle: 'Monthly',
      startDate: '20 Nov 2026',
      renewalDate: '20 Dec 2026',
      amount: 2999,
      status: 'Active',
    ),
  ];

  List<SchoolSubscription> get _filteredSubscriptions {
    final query = _searchController.text.toLowerCase();

    return _subscriptions.where((item) {
      final matchesSearch =
          item.school.toLowerCase().contains(query) ||
          item.schoolCode.toLowerCase().contains(query);

      final matchesStatus =
          _selectedStatus == 'All' || item.status == _selectedStatus;

      return matchesSearch && matchesStatus;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activeCount = _subscriptions
        .where((e) => e.status == 'Active')
        .length;
    final expiredCount = _subscriptions
        .where((e) => e.status == 'Expired')
        .length;
    final cancelledCount = _subscriptions
        .where((e) => e.status == 'Cancelled')
        .length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Subscriptions',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            'Manage school subscriptions and renewal details.',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 24),

          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _StatCard(
                title: 'Total Subscriptions',
                value: '${_subscriptions.length}',
                icon: Icons.card_membership_outlined,
                color: Colors.blue,
              ),
              _StatCard(
                title: 'Active',
                value: '$activeCount',
                icon: Icons.check_circle_outline,
                color: Colors.green,
              ),
              _StatCard(
                title: 'Expired',
                value: '$expiredCount',
                icon: Icons.event_busy_outlined,
                color: Colors.orange,
              ),
              _StatCard(
                title: 'Cancelled',
                value: '$cancelledCount',
                icon: Icons.cancel_outlined,
                color: Colors.red,
              ),
            ],
          ),

          const SizedBox(height: 28),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search school name or code...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 160,
                child: DropdownButtonFormField<String>(
                  initialValue: _selectedStatus,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    border: OutlineInputBorder(),
                  ),
                  items: ['All', 'Active', 'Expired', 'Cancelled']
                      .map(
                        (status) => DropdownMenuItem(
                          value: status,
                          child: Text(status),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() => _selectedStatus = value ?? 'All');
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columnSpacing: 28,
                headingRowColor: WidgetStateProperty.all(
                  const Color(0xFFF8FAFC),
                ),
                columns: const [
                  DataColumn(label: Text('School')),
                  DataColumn(label: Text('Plan')),
                  DataColumn(label: Text('Billing')),
                  DataColumn(label: Text('Start Date')),
                  DataColumn(label: Text('Renewal Date')),
                  DataColumn(label: Text('Amount')),
                  DataColumn(label: Text('Status')),
                  DataColumn(label: Text('Action')),
                ],
                rows: _filteredSubscriptions.map((item) {
                  return DataRow(
                    cells: [
                      DataCell(
                        SizedBox(
                          width: 190,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.school,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                item.schoolCode,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      DataCell(Text(item.plan)),
                      DataCell(Text(item.billingCycle)),
                      DataCell(Text(item.startDate)),
                      DataCell(Text(item.renewalDate)),
                      DataCell(Text('₹${item.amount.toStringAsFixed(0)}')),
                      DataCell(_StatusBadge(status: item.status)),
                      DataCell(
                        IconButton(
                          tooltip: 'View details',
                          icon: const Icon(Icons.visibility_outlined),
                          onPressed: () => _showDetails(item),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),

          if (_filteredSubscriptions.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: Text('No subscriptions found.')),
            ),
        ],
      ),
    );
  }

  void _showDetails(SchoolSubscription item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Subscription Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DetailRow(label: 'School', value: item.school),
            _DetailRow(label: 'School Code', value: item.schoolCode),
            _DetailRow(label: 'Plan', value: item.plan),
            _DetailRow(label: 'Billing Cycle', value: item.billingCycle),
            _DetailRow(label: 'Start Date', value: item.startDate),
            _DetailRow(label: 'Renewal Date', value: item.renewalDate),
            _DetailRow(
              label: 'Amount',
              value: '₹${item.amount.toStringAsFixed(0)}',
            ),
            _DetailRow(label: 'Status', value: item.status),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(color: Colors.grey.shade600)),
              const SizedBox(height: 5),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'Active' => Colors.green,
      'Expired' => Colors.orange,
      'Cancelled' => Colors.red,
      _ => Colors.grey,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 115,
            child: Text(label, style: TextStyle(color: Colors.grey.shade600)),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
