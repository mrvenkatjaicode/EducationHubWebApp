import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PrincipalDashboard extends StatelessWidget {
  const PrincipalDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildWelcomeSection(context),
          const SizedBox(height: 26),

          _buildStatistics(context),
          const SizedBox(height: 28),

          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= 900) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: _buildAttendanceCard()),
                    const SizedBox(width: 20),
                    Expanded(flex: 2, child: _buildFeeCard()),
                  ],
                );
              }

              return Column(
                children: [
                  _buildAttendanceCard(),
                  const SizedBox(height: 20),
                  _buildFeeCard(),
                ],
              );
            },
          ),

          const SizedBox(height: 28),

          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= 900) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildUpcomingExams()),
                    const SizedBox(width: 20),
                    Expanded(child: _buildRecentActivities()),
                  ],
                );
              }

              return Column(
                children: [
                  _buildUpcomingExams(),
                  const SizedBox(height: 20),
                  _buildRecentActivities(),
                ],
              );
            },
          ),

          const SizedBox(height: 28),
          _buildQuickActions(context),
        ],
      ),
    );
  }

  // WELCOME SECTION
  Widget _buildWelcomeSection(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 600;

        final welcome = const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good morning, Principal!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0F172A),
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Here is what is happening at your school today.',
              style: TextStyle(color: Color(0xFF64748B), fontSize: 14),
            ),
          ],
        );

        if (isWide) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [welcome, const _DateLabel()],
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [welcome, const SizedBox(height: 14), const _DateLabel()],
        );
      },
    );
  }

  // STATISTICS
  Widget _buildStatistics(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final cardWidth = width >= 1000
            ? (width - 48) / 4
            : width >= 600
            ? (width - 16) / 2
            : width;

        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            SizedBox(
              width: cardWidth,
              child: const _StatCard(
                title: 'Total Students',
                value: '1,250',
                subtitle: '+35 this month',
                icon: Icons.people_outline,
                color: Color(0xFF2563EB),
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: const _StatCard(
                title: 'Total Teachers',
                value: '85',
                subtitle: '78 active today',
                icon: Icons.person_outline,
                color: Color(0xFF16A34A),
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: const _StatCard(
                title: 'Total Classes',
                value: '24',
                subtitle: 'Across all grades',
                icon: Icons.class_outlined,
                color: Color(0xFFD97706),
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: const _StatCard(
                title: 'Attendance Today',
                value: '94.5%',
                subtitle: '1,181 students present',
                icon: Icons.fact_check_outlined,
                color: Color(0xFF9333EA),
              ),
            ),
          ],
        );
      },
    );
  }

  // ATTENDANCE CARD
  Widget _buildAttendanceCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Today's Attendance",
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            'Student attendance overview',
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 26),

          Row(
            children: [
              Expanded(
                child: _AttendanceNumber(
                  label: 'Present',
                  value: '1,181',
                  color: const Color(0xFF16A34A),
                ),
              ),
              Expanded(
                child: _AttendanceNumber(
                  label: 'Absent',
                  value: '52',
                  color: const Color(0xFFDC2626),
                ),
              ),
              Expanded(
                child: _AttendanceNumber(
                  label: 'Late',
                  value: '17',
                  color: const Color(0xFFD97706),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: const LinearProgressIndicator(
              value: 0.945,
              minHeight: 12,
              backgroundColor: Color(0xFFFEE2E2),
              color: Color(0xFF16A34A),
            ),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '94.5% attendance',
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Total: 1,250',
                style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // FEES CARD
  Widget _buildFeeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Fee Collection',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            'Academic year 2026–27',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),

          const SizedBox(height: 24),

          const Text(
            'Total Fee Collected',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 7),
          const Text(
            '₹42,50,000',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),

          const SizedBox(height: 22),

          const _FeeProgressRow(
            title: 'Collected',
            amount: '₹42.5L',
            progress: 0.75,
            color: Color(0xFF16A34A),
          ),
          const SizedBox(height: 18),
          const _FeeProgressRow(
            title: 'Pending',
            amount: '₹14.2L',
            progress: 0.25,
            color: Color(0xFFD97706),
          ),

          const SizedBox(height: 20),

          const Divider(),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Expected',
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const Text(
                '₹56.7L',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // UPCOMING EXAMS
  Widget _buildUpcomingExams() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Upcoming Examinations',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 20),

          const _ExamItem(
            title: 'Unit Test - 2',
            subtitle: 'Grade 6 to Grade 8',
            date: '12 Dec 2026',
            color: Color(0xFF2563EB),
          ),
          const Divider(height: 28),
          const _ExamItem(
            title: 'Quarterly Examination',
            subtitle: 'Grade 9 to Grade 12',
            date: '18 Dec 2026',
            color: Color(0xFFD97706),
          ),
          const Divider(height: 28),
          const _ExamItem(
            title: 'Practical Examination',
            subtitle: 'Grade 11 and Grade 12',
            date: '22 Dec 2026',
            color: Color(0xFF9333EA),
          ),
        ],
      ),
    );
  }

  // RECENT ACTIVITIES
  Widget _buildRecentActivities() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent Activities',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 20),

          const _ActivityItem(
            icon: Icons.person_add_alt_1,
            title: 'New student admission',
            description: '5 students admitted to Grade 6',
            time: '10:30 AM',
            color: Color(0xFF2563EB),
          ),
          const Divider(height: 28),
          const _ActivityItem(
            icon: Icons.fact_check_outlined,
            title: 'Attendance completed',
            description: 'All class attendance submitted',
            time: '09:45 AM',
            color: Color(0xFF16A34A),
          ),
          const Divider(height: 28),
          const _ActivityItem(
            icon: Icons.payments_outlined,
            title: 'Fee payment received',
            description: '₹15,000 received from a parent',
            time: '09:15 AM',
            color: Color(0xFFD97706),
          ),
        ],
      ),
    );
  }

  // QUICK ACTIONS
  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      _QuickActionData(
        title: 'Students',
        icon: Icons.people_outline,
        color: const Color(0xFF2563EB),
        route: '/principal/students',
      ),
      _QuickActionData(
        title: 'Teachers',
        icon: Icons.person_outline,
        color: const Color(0xFF16A34A),
        route: '/principal/teachers',
      ),
      _QuickActionData(
        title: 'Classes & Sections',
        icon: Icons.menu_book_outlined,
        color: const Color(0xFF9333EA),
        route: '/principal/classes',
      ),
      _QuickActionData(
        title: 'Attendance',
        icon: Icons.fact_check_outlined,
        color: const Color(0xFFD97706),
      ),
      _QuickActionData(
        title: 'Fees',
        icon: Icons.account_balance_wallet_outlined,
        color: const Color(0xFF9333EA),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Access',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 16),

        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;

            final cardWidth = width >= 1100
                ? (width - 64) / 5
                : width >= 800
                ? (width - 48) / 4
                : width >= 500
                ? (width - 16) / 2
                : width;

            return Wrap(
              spacing: 16,
              runSpacing: 16,
              children: actions.map((action) {
                return SizedBox(
                  width: cardWidth,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      if (action.route != null) {
                        context.go(action.route!);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${action.title} screen will be added next.',
                            ),
                          ),
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: _cardDecoration(),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: action.color.withOpacity(0.10),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(action.icon, color: action.color),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              action.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 13,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFFE2E8F0)),
    );
  }
}

// DATE LABEL
class _DateLabel extends StatelessWidget {
  const _DateLabel();

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final date = '${now.day}/${now.month}/${now.year}';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.calendar_today_outlined,
            size: 17,
            color: Color(0xFF64748B),
          ),
          const SizedBox(width: 9),
          Text(
            date,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

// STAT CARD
class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: TextStyle(color: Colors.grey.shade500, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

// ATTENDANCE NUMBER
class _AttendanceNumber extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _AttendanceNumber({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ],
    );
  }
}

// FEE PROGRESS
class _FeeProgressRow extends StatelessWidget {
  final String title;
  final String amount;
  final double progress;
  final Color color;

  const _FeeProgressRow({
    required this.title,
    required this.amount,
    required this.progress,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            Text(amount, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 9),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: const Color(0xFFF1F5F9),
            color: color,
          ),
        ),
      ],
    );
  }
}

// EXAM ITEM
class _ExamItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String date;
  final Color color;

  const _ExamItem({
    required this.title,
    required this.subtitle,
    required this.date,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 42,
          width: 42,
          decoration: BoxDecoration(
            color: color.withOpacity(0.10),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(Icons.event_note_outlined, color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            ],
          ),
        ),
        Text(date, style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
      ],
    );
  }
}

// ACTIVITY ITEM
class _ActivityItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String time;
  final Color color;

  const _ActivityItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.time,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.10),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 19),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            ],
          ),
        ),
        Text(time, style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
      ],
    );
  }
}

class _QuickActionData {
  final String title;
  final IconData icon;
  final Color color;
  final String? route;

  const _QuickActionData({
    required this.title,
    required this.icon,
    required this.color,
    this.route,
  });
}
