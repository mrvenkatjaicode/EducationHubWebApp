import 'package:flutter/material.dart';

class PaymentRecord {
  final String transactionId;
  final String school;
  final String plan;
  final String date;
  final double amount;
  final String method;
  final String status;

  const PaymentRecord({
    required this.transactionId,
    required this.school,
    required this.plan,
    required this.date,
    required this.amount,
    required this.method,
    required this.status,
  });
}

class PaymentsPage extends StatefulWidget {
  const PaymentsPage({super.key});

  @override
  State<PaymentsPage> createState() => _PaymentsPageState();
}

class _PaymentsPageState extends State<PaymentsPage> {
  final TextEditingController _searchController = TextEditingController();

  String _selectedStatus = 'All';

  final List<PaymentRecord> _payments = const [
    PaymentRecord(
      transactionId: 'TXN-2026-001',
      school: 'Green Valley Matric School',
      plan: 'Premium',
      date: '01 Dec 2026',
      amount: 49999,
      method: 'UPI',
      status: 'Success',
    ),
    PaymentRecord(
      transactionId: 'TXN-2026-002',
      school: 'Bright Future Academy',
      plan: 'Standard',
      date: '28 Nov 2026',
      amount: 2999,
      method: 'Net Banking',
      status: 'Success',
    ),
    PaymentRecord(
      transactionId: 'TXN-2026-003',
      school: 'Sunrise International School',
      plan: 'Basic',
      date: '25 Nov 2026',
      amount: 1499,
      method: 'UPI',
      status: 'Failed',
    ),
    PaymentRecord(
      transactionId: 'TXN-2026-004',
      school: 'Oakwood Higher Secondary School',
      plan: 'Standard',
      date: '20 Nov 2026',
      amount: 2999,
      method: 'Credit Card',
      status: 'Success',
    ),
    PaymentRecord(
      transactionId: 'TXN-2026-005',
      school: 'Little Stars Public School',
      plan: 'Premium',
      date: '15 Nov 2026',
      amount: 4999,
      method: 'UPI',
      status: 'Pending',
    ),
  ];

  List<PaymentRecord> get _filteredPayments {
    final query = _searchController.text.toLowerCase();

    return _payments.where((payment) {
      final matchesSearch =
          payment.school.toLowerCase().contains(query) ||
          payment.transactionId.toLowerCase().contains(query);

      final matchesStatus =
          _selectedStatus == 'All' || payment.status == _selectedStatus;

      return matchesSearch && matchesStatus;
    }).toList();
  }

  double get _successfulRevenue => _payments
      .where((p) => p.status == 'Success')
      .fold(0, (total, p) => total + p.amount);

  int get _successfulCount =>
      _payments.where((p) => p.status == 'Success').length;

  int get _failedCount => _payments.where((p) => p.status == 'Failed').length;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payments',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            'Monitor transactions and payment history across schools.',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 24),

          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _PaymentStatCard(
                title: 'Total Transactions',
                value: '${_payments.length}',
                icon: Icons.receipt_long_outlined,
                color: Colors.blue,
              ),
              _PaymentStatCard(
                title: 'Successful Payments',
                value: '$_successfulCount',
                icon: Icons.check_circle_outline,
                color: Colors.green,
              ),
              _PaymentStatCard(
                title: 'Failed Payments',
                value: '$_failedCount',
                icon: Icons.error_outline,
                color: Colors.red,
              ),
              _PaymentStatCard(
                title: 'Collected Revenue',
                value: '₹${_successfulRevenue.toStringAsFixed(0)}',
                icon: Icons.currency_rupee,
                color: Colors.purple,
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
                    hintText: 'Search school or transaction ID...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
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
                width: 150,
                child: DropdownButtonFormField<String>(
                  value: _selectedStatus,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    border: OutlineInputBorder(),
                  ),
                  items: ['All', 'Success', 'Failed', 'Pending']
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
                columnSpacing: 30,
                headingRowColor: WidgetStateProperty.all(
                  const Color(0xFFF8FAFC),
                ),
                columns: const [
                  DataColumn(label: Text('Transaction ID')),
                  DataColumn(label: Text('School')),
                  DataColumn(label: Text('Plan')),
                  DataColumn(label: Text('Date')),
                  DataColumn(label: Text('Amount')),
                  DataColumn(label: Text('Method')),
                  DataColumn(label: Text('Status')),
                  DataColumn(label: Text('Invoice')),
                ],
                rows: _filteredPayments.map((payment) {
                  return DataRow(
                    cells: [
                      DataCell(
                        Text(
                          payment.transactionId,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      DataCell(
                        SizedBox(width: 180, child: Text(payment.school)),
                      ),
                      DataCell(Text(payment.plan)),
                      DataCell(Text(payment.date)),
                      DataCell(Text('₹${payment.amount.toStringAsFixed(0)}')),
                      DataCell(Text(payment.method)),
                      DataCell(_PaymentStatusBadge(status: payment.status)),
                      DataCell(
                        IconButton(
                          tooltip: 'View invoice details',
                          icon: const Icon(Icons.receipt_outlined),
                          onPressed: () => _showInvoice(payment),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),

          if (_filteredPayments.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: Text('No payments found.')),
            ),
        ],
      ),
    );
  }

  void _showInvoice(PaymentRecord payment) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Payment Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _InvoiceRow(label: 'Transaction ID', value: payment.transactionId),
            _InvoiceRow(label: 'School', value: payment.school),
            _InvoiceRow(label: 'Plan', value: payment.plan),
            _InvoiceRow(label: 'Payment Date', value: payment.date),
            _InvoiceRow(
              label: 'Amount',
              value: '₹${payment.amount.toStringAsFixed(0)}',
            ),
            _InvoiceRow(label: 'Payment Method', value: payment.method),
            _InvoiceRow(label: 'Status', value: payment.status),
            const SizedBox(height: 8),
            Text(
              'Invoice generation and download will be connected later.',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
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

class _PaymentStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _PaymentStatCard({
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
              color: color.withOpacity(0.10),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: Colors.grey.shade600)),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentStatusBadge extends StatelessWidget {
  final String status;

  const _PaymentStatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'Success' => Colors.green,
      'Failed' => Colors.red,
      'Pending' => Colors.orange,
      _ => Colors.grey,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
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

class _InvoiceRow extends StatelessWidget {
  final String label;
  final String value;

  const _InvoiceRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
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
