import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TeachersPage extends StatefulWidget {
  const TeachersPage({super.key});

  @override
  State<TeachersPage> createState() => _TeachersPageState();
}

class _TeachersPageState extends State<TeachersPage> {
  final searchController = TextEditingController();

  String selectedDepartment = 'All';
  String selectedStatus = 'All';

  final List<Map<String, String>> teachers = [
    {
      'id': 'TCH001',
      'name': 'Priya Sharma',
      'employeeId': 'EMP1001',
      'department': 'Mathematics',
      'designation': 'Senior Teacher',
      'phone': '9876543210',
      'email': 'priya@example.com',
      'status': 'Active',
    },
    {
      'id': 'TCH002',
      'name': 'Arun Kumar',
      'employeeId': 'EMP1002',
      'department': 'Science',
      'designation': 'HOD',
      'phone': '9876543211',
      'email': 'arun@example.com',
      'status': 'Active',
    },
    {
      'id': 'TCH003',
      'name': 'Meena Raj',
      'employeeId': 'EMP1003',
      'department': 'English',
      'designation': 'Teacher',
      'phone': '9876543212',
      'email': 'meena@example.com',
      'status': 'On Leave',
    },
    {
      'id': 'TCH004',
      'name': 'Karthik S',
      'employeeId': 'EMP1004',
      'department': 'Computer Science',
      'designation': 'Senior Teacher',
      'phone': '9876543213',
      'email': 'karthik@example.com',
      'status': 'Active',
    },
    {
      'id': 'TCH005',
      'name': 'Divya Prakash',
      'employeeId': 'EMP1005',
      'department': 'Mathematics',
      'designation': 'Teacher',
      'phone': '9876543214',
      'email': 'divya@example.com',
      'status': 'Inactive',
    },
  ];

  List<Map<String, String>> get filteredTeachers {
    return teachers.where((teacher) {
      final query = searchController.text.toLowerCase();

      final matchesSearch =
          teacher['name']!.toLowerCase().contains(query) ||
          teacher['employeeId']!.toLowerCase().contains(query);

      final matchesDepartment =
          selectedDepartment == 'All' ||
          teacher['department'] == selectedDepartment;

      final matchesStatus =
          selectedStatus == 'All' || teacher['status'] == selectedStatus;

      return matchesSearch && matchesDepartment && matchesStatus;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = filteredTeachers;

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
                        'Teachers & Staff',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Manage your school teaching staff and employee records.',
                        style: TextStyle(color: Color(0xFF64748B)),
                      ),
                    ],
                  ),
                ),
                FilledButton.icon(
                  onPressed: () => context.push('/principal/teachers/create'),
                  icon: const Icon(Icons.person_add_alt_1),
                  label: const Text('Add Teacher'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                _statCard(
                  'Total Staff',
                  '85',
                  Icons.groups_outlined,
                  const Color(0xFF2563EB),
                ),
                _statCard(
                  'Active',
                  '78',
                  Icons.check_circle_outline,
                  const Color(0xFF16A34A),
                ),
                _statCard(
                  'On Leave',
                  '4',
                  Icons.event_busy_outlined,
                  const Color(0xFFF59E0B),
                ),
                _statCard(
                  'Inactive',
                  '3',
                  Icons.person_off_outlined,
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
                            hintText: 'Search teacher or employee ID',
                            prefixIcon: const Icon(Icons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 190,
                        child: DropdownButtonFormField<String>(
                          value: selectedDepartment,
                          decoration: const InputDecoration(
                            labelText: 'Department',
                            border: OutlineInputBorder(),
                          ),
                          items:
                              [
                                'All',
                                'Mathematics',
                                'Science',
                                'English',
                                'Computer Science',
                              ].map((value) {
                                return DropdownMenuItem(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                          onChanged: (value) {
                            setState(() => selectedDepartment = value!);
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
                          items: ['All', 'Active', 'On Leave', 'Inactive'].map((
                            value,
                          ) {
                            return DropdownMenuItem(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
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
                      child: Text('No teachers found.'),
                    )
                  else
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        headingRowColor: WidgetStateProperty.all(
                          const Color(0xFFF8FAFC),
                        ),
                        columns: const [
                          DataColumn(label: Text('Teacher')),
                          DataColumn(label: Text('Employee ID')),
                          DataColumn(label: Text('Department')),
                          DataColumn(label: Text('Designation')),
                          DataColumn(label: Text('Phone')),
                          DataColumn(label: Text('Status')),
                          DataColumn(label: Text('Action')),
                        ],
                        rows: filtered.map((teacher) {
                          return DataRow(
                            cells: [
                              DataCell(
                                Text(
                                  teacher['name']!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                onTap: () => context.push(
                                  '/principal/teachers/${teacher['id']}',
                                ),
                              ),
                              DataCell(Text(teacher['employeeId']!)),
                              DataCell(Text(teacher['department']!)),
                              DataCell(Text(teacher['designation']!)),
                              DataCell(Text(teacher['phone']!)),
                              DataCell(_statusBadge(teacher['status']!)),
                              DataCell(
                                IconButton(
                                  tooltip: 'View teacher',
                                  icon: const Icon(Icons.visibility_outlined),
                                  onPressed: () => context.push(
                                    '/principal/teachers/${teacher['id']}',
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
                      'Showing ${filtered.length} of ${teachers.length} demo records',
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
      'On Leave' => const Color(0xFFF59E0B),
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
