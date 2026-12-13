import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class StudentsPage extends StatefulWidget {
  const StudentsPage({super.key});

  @override
  State<StudentsPage> createState() => _StudentsPageState();
}

class _StudentsPageState extends State<StudentsPage> {
  final searchController = TextEditingController();

  String selectedStatus = 'All';
  String selectedClass = 'All';

  final List<Map<String, String>> students = [
    {
      'id': 'STU001',
      'name': 'Aarav Kumar',
      'class': 'Grade 10',
      'section': 'A',
      'admission': 'ADM2026001',
      'parent': 'Raj Kumar',
      'phone': '9876543210',
      'status': 'Active',
    },
    {
      'id': 'STU002',
      'name': 'Ananya Sharma',
      'class': 'Grade 9',
      'section': 'B',
      'admission': 'ADM2026002',
      'parent': 'Suresh Sharma',
      'phone': '9876543211',
      'status': 'Active',
    },
    {
      'id': 'STU003',
      'name': 'Vihaan Raj',
      'class': 'Grade 8',
      'section': 'A',
      'admission': 'ADM2026003',
      'parent': 'Rajesh Raj',
      'phone': '9876543212',
      'status': 'Inactive',
    },
    {
      'id': 'STU004',
      'name': 'Diya Prakash',
      'class': 'Grade 10',
      'section': 'B',
      'admission': 'ADM2026004',
      'parent': 'Prakash',
      'phone': '9876543213',
      'status': 'Active',
    },
    {
      'id': 'STU005',
      'name': 'Ishaan Mohan',
      'class': 'Grade 7',
      'section': 'A',
      'admission': 'ADM2026005',
      'parent': 'Mohan',
      'phone': '9876543214',
      'status': 'Transferred',
    },
  ];

  List<Map<String, String>> get filteredStudents {
    return students.where((student) {
      final query = searchController.text.toLowerCase();

      final matchesSearch =
          student['name']!.toLowerCase().contains(query) ||
          student['admission']!.toLowerCase().contains(query);

      final matchesStatus =
          selectedStatus == 'All' || student['status'] == selectedStatus;

      final matchesClass =
          selectedClass == 'All' || student['class'] == selectedClass;

      return matchesSearch && matchesStatus && matchesClass;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = filteredStudents;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Students',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Manage student records and admissions.',
                        style: TextStyle(color: Color(0xFF64748B)),
                      ),
                    ],
                  ),
                ),
                FilledButton.icon(
                  onPressed: () => context.push('/principal/students/create'),
                  icon: const Icon(Icons.add),
                  label: const Text('Add Student'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                _statCard(
                  'Total Students',
                  '1,250',
                  Icons.people_outline,
                  const Color(0xFF2563EB),
                ),
                _statCard(
                  'Active Students',
                  '1,210',
                  Icons.check_circle_outline,
                  const Color(0xFF16A34A),
                ),
                _statCard(
                  'Inactive',
                  '25',
                  Icons.pause_circle_outline,
                  const Color(0xFFF59E0B),
                ),
                _statCard(
                  'Transferred',
                  '15',
                  Icons.swap_horiz,
                  const Color(0xFF8B5CF6),
                ),
              ],
            ),
            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                children: [
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      SizedBox(
                        width: 280,
                        child: TextField(
                          controller: searchController,
                          onChanged: (_) => setState(() {}),
                          decoration: InputDecoration(
                            hintText: 'Search name or admission number',
                            prefixIcon: const Icon(Icons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 160,
                        child: DropdownButtonFormField<String>(
                          value: selectedClass,
                          decoration: const InputDecoration(
                            labelText: 'Class',
                            border: OutlineInputBorder(),
                          ),
                          items:
                              [
                                'All',
                                'Grade 7',
                                'Grade 8',
                                'Grade 9',
                                'Grade 10',
                              ].map((value) {
                                return DropdownMenuItem(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                          onChanged: (value) {
                            setState(() => selectedClass = value!);
                          },
                        ),
                      ),
                      SizedBox(
                        width: 160,
                        child: DropdownButtonFormField<String>(
                          value: selectedStatus,
                          decoration: const InputDecoration(
                            labelText: 'Status',
                            border: OutlineInputBorder(),
                          ),
                          items: ['All', 'Active', 'Inactive', 'Transferred']
                              .map((value) {
                                return DropdownMenuItem(
                                  value: value,
                                  child: Text(value),
                                );
                              })
                              .toList(),
                          onChanged: (value) {
                            setState(() => selectedStatus = value!);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  if (filtered.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(30),
                      child: Text('No students found.'),
                    )
                  else
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        headingRowColor: WidgetStateProperty.all(
                          const Color(0xFFF8FAFC),
                        ),
                        columns: const [
                          DataColumn(label: Text('Student')),
                          DataColumn(label: Text('Admission No.')),
                          DataColumn(label: Text('Class')),
                          DataColumn(label: Text('Parent / Guardian')),
                          DataColumn(label: Text('Phone')),
                          DataColumn(label: Text('Status')),
                          DataColumn(label: Text('Action')),
                        ],
                        rows: filtered.map((student) {
                          return DataRow(
                            cells: [
                              DataCell(
                                Text(
                                  student['name']!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                onTap: () => context.push(
                                  '/principal/students/${student['id']}',
                                ),
                              ),
                              DataCell(Text(student['admission']!)),
                              DataCell(
                                Text(
                                  '${student['class']} - ${student['section']}',
                                ),
                              ),
                              DataCell(Text(student['parent']!)),
                              DataCell(Text(student['phone']!)),
                              DataCell(_statusBadge(student['status']!)),
                              DataCell(
                                IconButton(
                                  tooltip: 'View student',
                                  icon: const Icon(Icons.visibility_outlined),
                                  onPressed: () => context.push(
                                    '/principal/students/${student['id']}',
                                  ),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'Showing ${filtered.length} of ${students.length} demo records',
                      style: const TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Container(
      width: 230,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(color: Color(0xFF64748B), fontSize: 12),
              ),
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
        ],
      ),
    );
  }

  Widget _statusBadge(String status) {
    final color = switch (status) {
      'Active' => const Color(0xFF16A34A),
      'Inactive' => const Color(0xFFF59E0B),
      _ => const Color(0xFF8B5CF6),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
}
