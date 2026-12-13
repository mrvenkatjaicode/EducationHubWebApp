import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SchoolDetailsPage extends StatelessWidget {
  final String schoolId;

  const SchoolDetailsPage({super.key, required this.schoolId});

  // Demo school data. Replace with your UI state or backend data later.
  Map<String, dynamic> get school {
    final schools = {
      'SCH-1001': {
        'name': 'Green Valley Matric School',
        'type': 'Matriculation',
        'email': 'info@greenvalley.edu',
        'phone': '+91 98765 43210',
        'address': 'Anna Nagar, Chennai',
        'city': 'Chennai',
        'state': 'Tamil Nadu',
        'principal': 'Arun Kumar',
        'status': 'Active',
        'plan': 'Premium',
        'billing': 'Yearly',
        'startDate': '01 Jan 2026',
        'renewalDate': '01 Jan 2027',
        'amount': '₹49,999',
        'students': '1,250',
        'teachers': '85',
        'classes': '24',
      },
      'SCH-1002': {
        'name': 'Bright Future Academy',
        'type': 'CBSE',
        'email': 'contact@brightfuture.edu',
        'phone': '+91 98765 12345',
        'address': 'RS Puram, Coimbatore',
        'city': 'Coimbatore',
        'state': 'Tamil Nadu',
        'principal': 'Priya Sharma',
        'status': 'Active',
        'plan': 'Standard',
        'billing': 'Yearly',
        'startDate': '15 Mar 2026',
        'renewalDate': '15 Mar 2027',
        'amount': '₹29,999',
        'students': '850',
        'teachers': '52',
        'classes': '18',
      },
    };

    return schools[schoolId] ??
        {
          'name': 'Sunrise International School',
          'type': 'International',
          'email': 'info@sunrise.edu',
          'phone': '+91 98765 11111',
          'address': 'Main Road',
          'city': 'Madurai',
          'state': 'Tamil Nadu',
          'principal': 'Not Assigned',
          'status': 'Pending',
          'plan': 'Basic',
          'billing': 'Monthly',
          'startDate': '01 Dec 2026',
          'renewalDate': '01 Jan 2027',
          'amount': '₹1,499',
          'students': '0',
          'teachers': '0',
          'classes': '0',
        };
  }

  @override
  Widget build(BuildContext context) {
    final data = school;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context, data),

          const SizedBox(height: 24),

          _buildSchoolProfile(data),

          const SizedBox(height: 24),

          _buildStatistics(data),

          const SizedBox(height: 24),

          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 900;

              if (isWide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: _buildSchoolInformation(data)),
                    const SizedBox(width: 20),
                    Expanded(
                      flex: 2,
                      child: _buildSubscriptionInformation(data),
                    ),
                  ],
                );
              }

              return Column(
                children: [
                  _buildSchoolInformation(data),
                  const SizedBox(height: 20),
                  _buildSubscriptionInformation(data),
                ],
              );
            },
          ),

          const SizedBox(height: 24),

          _buildRecentActivity(),
        ],
      ),
    );
  }

  // HEADER
  Widget _buildHeader(BuildContext context, Map<String, dynamic> data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back),
            ),
            const SizedBox(width: 8),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'School Details',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'View and manage school information.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            OutlinedButton.icon(
              onPressed: () {
                context.push('/super-admin/schools/$schoolId/staff');
              },
              icon: const Icon(Icons.people_outline),
              label: const Text('Staff & Access'),
            ),
            FilledButton.icon(
              onPressed: () {
                context.push('/super-admin/schools/$schoolId/edit');
              },
              icon: const Icon(Icons.edit_outlined),
              label: const Text('Edit School'),
            ),
          ],
        ),
      ],
    );
  }

  // SCHOOL PROFILE
  Widget _buildSchoolProfile(Map<String, dynamic> data) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: _cardDecoration(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;

          final profile = Row(
            children: [
              Container(
                height: 64,
                width: 64,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.school_outlined,
                  size: 34,
                  color: Color(0xFF2563EB),
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data['name'],
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '$schoolId • ${data['type']}',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _StatusBadge(status: data['status']),
                  ],
                ),
              ),
            ],
          );

          if (isWide) {
            return Row(
              children: [
                Expanded(child: profile),
                const SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'Assigned Principal',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      data['principal'],
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              profile,
              const SizedBox(height: 18),
              const Text(
                'Assigned Principal',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const SizedBox(height: 5),
              Text(
                data['principal'],
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          );
        },
      ),
    );
  }

  // STATISTICS
  Widget _buildStatistics(Map<String, dynamic> data) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final cardWidth = width >= 900
            ? (width - 48) / 4
            : width >= 500
            ? (width - 16) / 2
            : width;

        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            SizedBox(
              width: cardWidth,
              child: _StatCard(
                title: 'Total Students',
                value: data['students'],
                icon: Icons.people_outline,
                color: Colors.blue,
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: _StatCard(
                title: 'Total Teachers',
                value: data['teachers'],
                icon: Icons.person_outline,
                color: Colors.green,
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: _StatCard(
                title: 'Total Classes',
                value: data['classes'],
                icon: Icons.class_outlined,
                color: Colors.orange,
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: _StatCard(
                title: 'Subscription Plan',
                value: data['plan'],
                icon: Icons.layers_outlined,
                color: Colors.purple,
              ),
            ),
          ],
        );
      },
    );
  }

  // SCHOOL INFORMATION
  Widget _buildSchoolInformation(Map<String, dynamic> data) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'School Information',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 22),

          _InfoRow(
            icon: Icons.school_outlined,
            label: 'School Name',
            value: data['name'],
          ),
          _InfoRow(
            icon: Icons.category_outlined,
            label: 'School Type',
            value: data['type'],
          ),
          _InfoRow(
            icon: Icons.email_outlined,
            label: 'Email Address',
            value: data['email'],
          ),
          _InfoRow(
            icon: Icons.phone_outlined,
            label: 'Phone Number',
            value: data['phone'],
          ),
          _InfoRow(
            icon: Icons.location_on_outlined,
            label: 'Address',
            value: data['address'],
          ),
          _InfoRow(
            icon: Icons.location_city_outlined,
            label: 'City',
            value: data['city'],
          ),
          _InfoRow(
            icon: Icons.map_outlined,
            label: 'State',
            value: data['state'],
          ),
        ],
      ),
    );
  }

  // SUBSCRIPTION INFORMATION
  Widget _buildSubscriptionInformation(Map<String, dynamic> data) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Subscription Information',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 22),

          _InfoRow(
            icon: Icons.layers_outlined,
            label: 'Current Plan',
            value: data['plan'],
          ),
          _InfoRow(
            icon: Icons.calendar_month_outlined,
            label: 'Billing Cycle',
            value: data['billing'],
          ),
          _InfoRow(
            icon: Icons.event_outlined,
            label: 'Start Date',
            value: data['startDate'],
          ),
          _InfoRow(
            icon: Icons.event_available_outlined,
            label: 'Renewal Date',
            value: data['renewalDate'],
          ),

          const Divider(height: 28),

          const Text(
            'Subscription Amount',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 8),
          Text(
            data['amount'],
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w700,
              color: Color(0xFF2563EB),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Per ${data['billing'].toString().toLowerCase()}',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
        ],
      ),
    );
  }

  // RECENT ACTIVITY
  Widget _buildRecentActivity() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent Activity',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 22),

          const _ActivityItem(
            title: 'School registered',
            description: 'School was added to EducationHub.',
            date: '01 Jan 2026',
            icon: Icons.add_business_outlined,
            color: Colors.blue,
          ),
          const _ActivityItem(
            title: 'Subscription activated',
            description: 'Premium plan activated successfully.',
            date: '01 Jan 2026',
            icon: Icons.verified_outlined,
            color: Colors.green,
          ),
          const _ActivityItem(
            title: 'School profile updated',
            description: 'School information was updated.',
            date: '05 Jan 2026',
            icon: Icons.edit_outlined,
            color: Colors.orange,
          ),
        ],
      ),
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

// STAT CARD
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
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.10),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 23),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// INFORMATION ROW
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 19),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 19, color: Colors.grey.shade500),
          const SizedBox(width: 12),
          SizedBox(
            width: 115,
            child: Text(
              label,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

// STATUS BADGE
class _StatusBadge extends StatelessWidget {
  final String status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'Active' => Colors.green,
      'Pending' => Colors.orange,
      'Suspended' => Colors.red,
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

// ACTIVITY ITEM
class _ActivityItem extends StatelessWidget {
  final String title;
  final String description;
  final String date;
  final IconData icon;
  final Color color;

  const _ActivityItem({
    required this.title,
    required this.description,
    required this.date,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.10),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 19, color: color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            date,
            style: TextStyle(color: Colors.grey.shade500, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
