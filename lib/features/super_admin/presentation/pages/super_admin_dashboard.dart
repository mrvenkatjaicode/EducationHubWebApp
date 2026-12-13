import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

class SuperAdminDashboard extends StatelessWidget {
  const SuperAdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 25),
          _buildStatistics(),
          const SizedBox(height: 25),
          _buildAnalyticsSection(),
          const SizedBox(height: 25),
          _buildRecentSchools(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Platform Overview',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.navy,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Monitor your EducationHub platform performance.',
                style: TextStyle(fontSize: 13, color: Colors.blueGrey),
              ),
            ],
          ),
        ),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.download_outlined, size: 18),
          label: const Text('Export Report'),
        ),
      ],
    );
  }

  Widget _buildStatistics() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth > 1100
            ? 4
            : constraints.maxWidth > 650
            ? 2
            : 1;

        const spacing = 16.0;
        final cardWidth =
            (constraints.maxWidth - (columns - 1) * spacing) / columns;

        final statistics = [
          _StatData(
            title: 'Total Schools',
            value: '248',
            change: '+12.5%',
            description: 'Compared to last month',
            icon: Icons.apartment_rounded,
            color: const Color(0xFF2563EB),
          ),
          _StatData(
            title: 'Active Schools',
            value: '216',
            change: '+8.2%',
            description: 'Currently subscribed',
            icon: Icons.domain_verification_outlined,
            color: const Color(0xFF16A34A),
          ),
          _StatData(
            title: 'Total Students',
            value: '84,520',
            change: '+15.3%',
            description: 'Across all schools',
            icon: Icons.school_outlined,
            color: const Color(0xFF9333EA),
          ),
          _StatData(
            title: 'Monthly Revenue',
            value: '₹4.8L',
            change: '+10.8%',
            description: 'Compared to last month',
            icon: Icons.currency_rupee_rounded,
            color: const Color(0xFFEA580C),
          ),
        ];

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: statistics.map((item) {
            return SizedBox(
              width: cardWidth,
              child: _StatCard(data: item),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildAnalyticsSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 850;

        return Flex(
          direction: isWide ? Axis.horizontal : Axis.vertical,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExpandedIfWide(isWide: isWide, child: const _RevenueChart()),
            SizedBox(width: isWide ? 18 : 0, height: isWide ? 0 : 18),
            ExpandedIfWide(isWide: isWide, child: const _PlatformActivity()),
          ],
        );
      },
    );
  }

  Widget _buildRecentSchools() {
    final schools = [
      ['Green Valley Matric School', 'Chennai', '12 Dec 2026', 'Active'],
      ['Bright Future Academy', 'Coimbatore', '10 Dec 2026', 'Active'],
      ['Sunrise International School', 'Madurai', '09 Dec 2026', 'Pending'],
      ['Little Stars Public School', 'Puducherry', '08 Dec 2026', 'Active'],
    ];

    return _DashboardCard(
      title: 'Recent School Registrations',
      subtitle: 'Latest schools registered on EducationHub',
      trailing: TextButton(onPressed: () {}, child: const Text('View all')),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columnSpacing: 45,
          headingRowHeight: 48,
          dataRowMinHeight: 60,
          dataRowMaxHeight: 60,
          columns: const [
            DataColumn(label: Text('School Name')),
            DataColumn(label: Text('Location')),
            DataColumn(label: Text('Registered On')),
            DataColumn(label: Text('Status')),
          ],
          rows: schools.map((school) {
            return DataRow(
              cells: [
                DataCell(
                  Text(
                    school[0],
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                DataCell(Text(school[1])),
                DataCell(Text(school[2])),
                DataCell(_StatusBadge(status: school[3])),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}

class ExpandedIfWide extends StatelessWidget {
  final bool isWide;
  final Widget child;

  const ExpandedIfWide({super.key, required this.isWide, required this.child});

  @override
  Widget build(BuildContext context) {
    return isWide
        ? Expanded(child: child)
        : SizedBox(width: double.infinity, child: child);
  }
}

class _StatData {
  final String title;
  final String value;
  final String change;
  final String description;
  final IconData icon;
  final Color color;

  const _StatData({
    required this.title,
    required this.value,
    required this.change,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class _StatCard extends StatelessWidget {
  final _StatData data;

  const _StatCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                data.title,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: data.color.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(data.icon, color: data.color, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 17),
          Text(
            data.value,
            style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: AppTheme.navy,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Text(
                data.change,
                style: const TextStyle(
                  color: Color(0xFF16A34A),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  data.description,
                  style: const TextStyle(color: Colors.blueGrey, fontSize: 11),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;
  final Widget? trailing;

  const _DashboardCard({
    required this.title,
    required this.subtitle,
    required this.child,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppTheme.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.navy,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.blueGrey,
                      ),
                    ),
                  ],
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }
}

class _RevenueChart extends StatelessWidget {
  const _RevenueChart();

  @override
  Widget build(BuildContext context) {
    return _DashboardCard(
      title: 'Revenue Overview',
      subtitle: 'Monthly platform revenue',
      trailing: const Text(
        '2026',
        style: TextStyle(fontSize: 12, color: Colors.blueGrey),
      ),
      child: SizedBox(
        height: 260,
        child: BarChart(
          BarChartData(
            maxY: 8,
            minY: 0,
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              getDrawingHorizontalLine: (value) {
                return FlLine(color: AppTheme.border, strokeWidth: 1);
              },
            ),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 42,
                  getTitlesWidget: (value, meta) {
                    return Text(
                      '₹${value.toInt()}L',
                      style: const TextStyle(
                        fontSize: 10,
                        color: Colors.blueGrey,
                      ),
                    );
                  },
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];

                    final index = value.toInt();

                    if (index < 0 || index >= months.length) {
                      return const SizedBox();
                    }

                    return Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        months[index],
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.blueGrey,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            barGroups: List.generate(6, (index) {
              const values = [2.5, 3.8, 3.2, 5.4, 4.8, 6.5];

              return BarChartGroupData(
                x: index,
                barRods: [
                  BarChartRodData(
                    toY: values[index],
                    width: 22,
                    color: AppTheme.primary,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(5),
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _PlatformActivity extends StatelessWidget {
  const _PlatformActivity();

  @override
  Widget build(BuildContext context) {
    final activities = [
      ['New school registered', 'Green Valley Matric School', '10 min ago'],
      ['Subscription activated', 'Bright Future Academy', '1 hour ago'],
      ['Payment received', 'Sunrise International School', '3 hours ago'],
      ['New administrator added', 'Little Stars Public School', 'Yesterday'],
    ];

    return _DashboardCard(
      title: 'Recent Activities',
      subtitle: 'Latest platform updates',
      child: Column(
        children: activities.map((activity) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 9,
                  height: 9,
                  margin: const EdgeInsets.only(top: 5),
                  decoration: const BoxDecoration(
                    color: AppTheme.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        activity[0],
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        activity[1],
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.blueGrey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        activity[2],
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.blueGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final isActive = status == 'Active';

    final color = isActive ? const Color(0xFF16A34A) : const Color(0xFFD97706);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
