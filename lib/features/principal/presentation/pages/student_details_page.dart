import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class StudentDetailsPage extends StatelessWidget {
  final String studentId;

  const StudentDetailsPage({super.key, required this.studentId});

  Map<String, String> get student {
    // Demo data. Replace with your actual student data later.
    final records = {
      'STU001': {
        'name': 'Aarav Kumar',
        'admission': 'ADM2026001',
        'class': 'Grade 10',
        'section': 'A',
        'roll': '12',
        'dob': '15 June 2010',
        'gender': 'Male',
        'blood': 'O+',
        'status': 'Active',
        'parent': 'Raj Kumar',
        'phone': '9876543210',
        'email': 'rajkumar@example.com',
        'address': 'Anna Nagar, Chennai, Tamil Nadu',
      },
      'STU002': {
        'name': 'Ananya Sharma',
        'admission': 'ADM2026002',
        'class': 'Grade 9',
        'section': 'B',
        'roll': '08',
        'dob': '22 March 2011',
        'gender': 'Female',
        'blood': 'B+',
        'status': 'Active',
        'parent': 'Suresh Sharma',
        'phone': '9876543211',
        'email': 'suresh@example.com',
        'address': 'RS Puram, Coimbatore, Tamil Nadu',
      },
    };

    return records[studentId] ?? records['STU001']!;
  }

  @override
  Widget build(BuildContext context) {
    final data = student;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Student Profile',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'View student information and academic overview.',
                        style: TextStyle(color: Color(0xFF64748B)),
                      ),
                    ],
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    context.push('/principal/students/$studentId/edit');
                  },
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit Student'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Student header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: _cardDecoration(),
              child: Wrap(
                spacing: 24,
                runSpacing: 20,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 38,
                    backgroundColor: const Color(0xFFEFF6FF),
                    child: Text(
                      data['name']!.substring(0, 1),
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2563EB),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 300,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['name']!,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Admission No: ${data['admission']}',
                          style: const TextStyle(color: Color(0xFF64748B)),
                        ),
                        const SizedBox(height: 8),
                        _badge(data['status']!),
                      ],
                    ),
                  ),
                  _headerInfo(
                    'Class & Section',
                    '${data['class']} - ${data['section']}',
                  ),
                  _headerInfo('Roll Number', data['roll']!),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // Overview cards
            LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth > 850
                    ? (constraints.maxWidth - 36) / 4
                    : constraints.maxWidth > 550
                    ? (constraints.maxWidth - 12) / 2
                    : constraints.maxWidth;

                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    SizedBox(
                      width: width,
                      child: _overviewCard(
                        'Attendance',
                        '94.5%',
                        'This academic year',
                        Icons.calendar_month_outlined,
                        const Color(0xFF2563EB),
                      ),
                    ),
                    SizedBox(
                      width: width,
                      child: _overviewCard(
                        'Present Days',
                        '170',
                        'Out of 180 working days',
                        Icons.check_circle_outline,
                        const Color(0xFF16A34A),
                      ),
                    ),
                    SizedBox(
                      width: width,
                      child: _overviewCard(
                        'Fee Paid',
                        '₹35,000',
                        'Academic year 2026-27',
                        Icons.payments_outlined,
                        const Color(0xFF8B5CF6),
                      ),
                    ),
                    SizedBox(
                      width: width,
                      child: _overviewCard(
                        'Fee Pending',
                        '₹5,000',
                        'Outstanding balance',
                        Icons.account_balance_wallet_outlined,
                        const Color(0xFFF59E0B),
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 22),

            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 850;

                final personal = _informationCard(
                  title: 'Personal Information',
                  icon: Icons.person_outline,
                  children: [
                    _detail('Full Name', data['name']!),
                    _detail('Date of Birth', data['dob']!),
                    _detail('Gender', data['gender']!),
                    _detail('Blood Group', data['blood']!),
                    _detail('Admission Number', data['admission']!),
                    _detail('Student ID', studentId),
                  ],
                );

                final parent = _informationCard(
                  title: 'Parent / Guardian Information',
                  icon: Icons.family_restroom_outlined,
                  children: [
                    _detail('Parent Name', data['parent']!),
                    _detail('Mobile Number', data['phone']!),
                    _detail('Email Address', data['email']!),
                    _detail('Address', data['address']!),
                  ],
                );

                return isWide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: personal),
                          const SizedBox(width: 18),
                          Expanded(child: parent),
                        ],
                      )
                    : Column(
                        children: [
                          personal,
                          const SizedBox(height: 18),
                          parent,
                        ],
                      );
              },
            ),

            const SizedBox(height: 22),

            // Academic information
            _informationCard(
              title: 'Academic Information',
              icon: Icons.school_outlined,
              children: [
                _detail('Academic Year', '2026 - 2027'),
                _detail('Class', data['class']!),
                _detail('Section', data['section']!),
                _detail('Roll Number', data['roll']!),
                _detail('Class Teacher', 'Mrs. Priya'),
                _detail('School', 'Green Valley Matric School'),
              ],
            ),

            const SizedBox(height: 22),

            // Recent activity
            _informationCard(
              title: 'Recent Activity',
              icon: Icons.history,
              children: [
                _activity(
                  'Attendance marked present',
                  'Today, 9:00 AM',
                  Icons.check_circle_outline,
                  const Color(0xFF16A34A),
                ),
                _activity(
                  'Term fee payment recorded',
                  '02 December 2026',
                  Icons.payments_outlined,
                  const Color(0xFF2563EB),
                ),
                _activity(
                  'Student profile updated',
                  '25 November 2026',
                  Icons.edit_outlined,
                  const Color(0xFF8B5CF6),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: const Color(0xFFE2E8F0)),
    );
  }

  Widget _headerInfo(String title, String value) {
    return SizedBox(
      width: 150,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(color: Color(0xFF64748B), fontSize: 12),
          ),
          const SizedBox(height: 7),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _badge(String status) {
    final color = status == 'Active'
        ? const Color(0xFF16A34A)
        : const Color(0xFFF59E0B);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _overviewCard(
    String title,
    String value,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(color: Color(0xFF64748B), fontSize: 13),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8)),
          ),
        ],
      ),
    );
  }

  Widget _informationCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF2563EB)),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 600 ? 2 : 1;
              final width =
                  (constraints.maxWidth - (columns - 1) * 20) / columns;

              return Wrap(
                spacing: 20,
                runSpacing: 22,
                children: children.map((child) {
                  return SizedBox(width: width, child: child);
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _detail(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF0F172A),
          ),
        ),
      ],
    );
  }

  Widget _activity(String title, String date, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color, size: 19),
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
                  date,
                  style: const TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 12,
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
