import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TeacherDetailsPage extends StatelessWidget {
  final String teacherId;

  const TeacherDetailsPage({super.key, required this.teacherId});

  Map<String, String> get teacher {
    final records = {
      'TCH001': {
        'name': 'Priya Sharma',
        'employeeId': 'EMP1001',
        'department': 'Mathematics',
        'designation': 'Senior Teacher',
        'gender': 'Female',
        'phone': '9876543210',
        'email': 'priya@example.com',
        'qualification': 'M.Sc Mathematics, B.Ed',
        'experience': '8 Years',
        'employment': 'Full Time',
        'joiningDate': '10 June 2018',
        'address': 'Anna Nagar, Chennai, Tamil Nadu',
        'status': 'Active',
      },
      'TCH002': {
        'name': 'Arun Kumar',
        'employeeId': 'EMP1002',
        'department': 'Science',
        'designation': 'Head of Department',
        'gender': 'Male',
        'phone': '9876543211',
        'email': 'arun@example.com',
        'qualification': 'M.Sc Physics, B.Ed',
        'experience': '12 Years',
        'employment': 'Full Time',
        'joiningDate': '12 June 2015',
        'address': 'RS Puram, Coimbatore, Tamil Nadu',
        'status': 'Active',
      },
    };

    return records[teacherId] ?? records['TCH001']!;
  }

  @override
  Widget build(BuildContext context) {
    final data = teacher;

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
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.arrow_back),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Teacher Profile',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'View teacher and employment information.',
                        style: TextStyle(color: Color(0xFF64748B)),
                      ),
                    ],
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () =>
                      context.push('/principal/teachers/$teacherId/edit'),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit Teacher'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Profile header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: _decoration(),
              child: Wrap(
                spacing: 24,
                runSpacing: 18,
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
                    width: 260,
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
                        const SizedBox(height: 5),
                        Text(
                          '${data['designation']} • ${data['department']}',
                          style: const TextStyle(color: Color(0xFF64748B)),
                        ),
                        const SizedBox(height: 9),
                        _badge(data['status']!),
                      ],
                    ),
                  ),
                  _headerInfo('Employee ID', data['employeeId']!),
                  _headerInfo('Joining Date', data['joiningDate']!),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // Summary cards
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
                      child: _summary(
                        'Experience',
                        data['experience']!,
                        Icons.work_outline,
                        const Color(0xFF2563EB),
                      ),
                    ),
                    SizedBox(
                      width: width,
                      child: _summary(
                        'Employment',
                        data['employment']!,
                        Icons.badge_outlined,
                        const Color(0xFF16A34A),
                      ),
                    ),
                    SizedBox(
                      width: width,
                      child: _summary(
                        'Classes Assigned',
                        '4 Classes',
                        Icons.class_outlined,
                        const Color(0xFF8B5CF6),
                      ),
                    ),
                    SizedBox(
                      width: width,
                      child: _summary(
                        'Subjects',
                        'Mathematics',
                        Icons.menu_book_outlined,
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
                final personal =
                    _infoCard('Personal Information', Icons.person_outline, [
                      _detail('Full Name', data['name']!),
                      _detail('Gender', data['gender']!),
                      _detail('Mobile Number', data['phone']!),
                      _detail('Email Address', data['email']!),
                      _detail('Address', data['address']!),
                    ]);

                final professional = _infoCard(
                  'Professional Information',
                  Icons.school_outlined,
                  [
                    _detail('Employee ID', data['employeeId']!),
                    _detail('Department', data['department']!),
                    _detail('Designation', data['designation']!),
                    _detail('Qualification', data['qualification']!),
                    _detail('Experience', data['experience']!),
                    _detail('Employment Type', data['employment']!),
                    _detail('Joining Date', data['joiningDate']!),
                  ],
                );

                if (constraints.maxWidth > 850) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: personal),
                      const SizedBox(width: 18),
                      Expanded(child: professional),
                    ],
                  );
                }

                return Column(
                  children: [
                    personal,
                    const SizedBox(height: 18),
                    professional,
                  ],
                );
              },
            ),

            const SizedBox(height: 22),

            _infoCard('Assigned Classes & Subjects', Icons.class_outlined, [
              _classRow('Grade 8', 'A', 'Mathematics'),
              _classRow('Grade 9', 'A', 'Mathematics'),
              _classRow('Grade 10', 'A', 'Mathematics'),
              _classRow('Grade 10', 'B', 'Mathematics'),
            ]),

            const SizedBox(height: 22),

            _infoCard('Recent Activity', Icons.history, [
              _activity('Attendance marked', 'Today, 8:45 AM'),
              _activity('Timetable updated', '05 December 2026'),
              _activity('Staff profile reviewed', '01 December 2026'),
            ]),
          ],
        ),
      ),
    );
  }

  BoxDecoration _decoration() {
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
            style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 7),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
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
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _summary(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _decoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(color: Color(0xFF64748B), fontSize: 12),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(String title, IconData icon, List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: _decoration(),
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
          ...children,
        ],
      ),
    );
  }

  Widget _detail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 17),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _classRow(String grade, String section, String subject) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          const Icon(Icons.class_outlined, color: Color(0xFF64748B)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              '$grade - Section $section',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Text(subject, style: const TextStyle(color: Color(0xFF64748B))),
        ],
      ),
    );
  }

  Widget _activity(String title, String date) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          const Icon(Icons.circle, size: 9, color: Color(0xFF2563EB)),
          const SizedBox(width: 12),
          Expanded(child: Text(title)),
          Text(
            date,
            style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }
}
