import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SchoolClass {
  final String id;
  final String name;
  final int sections;
  final int students;
  final int capacity;
  final String classTeacher;
  final String level;

  const SchoolClass({
    required this.id,
    required this.name,
    required this.sections,
    required this.students,
    required this.capacity,
    required this.classTeacher,
    required this.level,
  });
}

class ClassesPage extends StatefulWidget {
  const ClassesPage({super.key});

  @override
  State<ClassesPage> createState() => _ClassesPageState();
}

class _ClassesPageState extends State<ClassesPage> {
  final TextEditingController _searchController = TextEditingController();

  String selectedYear = '2026–2027';

  final List<String> academicYears = ['2026–2027', '2025–2026', '2024–2025'];

  final List<SchoolClass> classes = [
    const SchoolClass(
      id: 'CLS001',
      name: 'LKG',
      sections: 2,
      students: 48,
      capacity: 60,
      classTeacher: 'Priya Sharma',
      level: 'Pre Primary',
    ),
    const SchoolClass(
      id: 'CLS002',
      name: 'UKG',
      sections: 2,
      students: 52,
      capacity: 60,
      classTeacher: 'Anitha Raj',
      level: 'Pre Primary',
    ),
    const SchoolClass(
      id: 'CLS003',
      name: 'Grade 1',
      sections: 3,
      students: 75,
      capacity: 90,
      classTeacher: 'Arun Kumar',
      level: 'Primary',
    ),
    const SchoolClass(
      id: 'CLS004',
      name: 'Grade 2',
      sections: 3,
      students: 78,
      capacity: 90,
      classTeacher: 'Meena Devi',
      level: 'Primary',
    ),
    const SchoolClass(
      id: 'CLS005',
      name: 'Grade 3',
      sections: 3,
      students: 82,
      capacity: 90,
      classTeacher: 'Karthik S',
      level: 'Primary',
    ),
    const SchoolClass(
      id: 'CLS006',
      name: 'Grade 4',
      sections: 3,
      students: 80,
      capacity: 90,
      classTeacher: 'Divya R',
      level: 'Primary',
    ),
    const SchoolClass(
      id: 'CLS007',
      name: 'Grade 5',
      sections: 3,
      students: 85,
      capacity: 90,
      classTeacher: 'Suresh Kumar',
      level: 'Primary',
    ),
    const SchoolClass(
      id: 'CLS008',
      name: 'Grade 6',
      sections: 3,
      students: 90,
      capacity: 105,
      classTeacher: 'Kavitha M',
      level: 'Middle School',
    ),
    const SchoolClass(
      id: 'CLS009',
      name: 'Grade 7',
      sections: 3,
      students: 88,
      capacity: 105,
      classTeacher: 'Rajesh P',
      level: 'Middle School',
    ),
    const SchoolClass(
      id: 'CLS010',
      name: 'Grade 8',
      sections: 3,
      students: 92,
      capacity: 105,
      classTeacher: 'Lakshmi N',
      level: 'Middle School',
    ),
    const SchoolClass(
      id: 'CLS011',
      name: 'Grade 9',
      sections: 3,
      students: 96,
      capacity: 105,
      classTeacher: 'Vijay Anand',
      level: 'High School',
    ),
    const SchoolClass(
      id: 'CLS012',
      name: 'Grade 10',
      sections: 3,
      students: 94,
      capacity: 105,
      classTeacher: 'Ramesh B',
      level: 'High School',
    ),
    const SchoolClass(
      id: 'CLS013',
      name: 'Grade 11',
      sections: 2,
      students: 65,
      capacity: 70,
      classTeacher: 'Saranya K',
      level: 'Higher Secondary',
    ),
    const SchoolClass(
      id: 'CLS014',
      name: 'Grade 12',
      sections: 2,
      students: 62,
      capacity: 70,
      classTeacher: 'Mohan Raj',
      level: 'Higher Secondary',
    ),
  ];

  List<SchoolClass> get filteredClasses {
    final query = _searchController.text.toLowerCase().trim();

    if (query.isEmpty) return classes;

    return classes.where((item) {
      return item.name.toLowerCase().contains(query) ||
          item.level.toLowerCase().contains(query) ||
          item.classTeacher.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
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
                        'Classes & Sections',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Manage classes, sections and class teachers.',
                        style: TextStyle(color: Color(0xFF64748B)),
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () => context.push('/principal/classes/create'),
                  icon: const Icon(Icons.add),
                  label: const Text('Add Class'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _statCard(
                  'Total Classes',
                  '14',
                  Icons.menu_book_outlined,
                  Colors.blue,
                ),
                _statCard(
                  'Total Sections',
                  '38',
                  Icons.grid_view_rounded,
                  Colors.purple,
                ),
                _statCard(
                  'Total Students',
                  '1,027',
                  Icons.groups_outlined,
                  Colors.green,
                ),
                _statCard(
                  'Class Teachers',
                  '14',
                  Icons.person_outline,
                  Colors.orange,
                ),
              ],
            ),

            const SizedBox(height: 28),

            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Class Overview',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
                const Text(
                  'Academic Year',
                  style: TextStyle(color: Color(0xFF64748B)),
                ),
                const SizedBox(width: 10),
                DropdownButton<String>(
                  value: selectedYear,
                  underline: const SizedBox(),
                  items: academicYears.map((year) {
                    return DropdownMenuItem(value: year, child: Text(year));
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => selectedYear = value);
                    }
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search by class, level or class teacher...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
              ),
            ),

            const SizedBox(height: 20),

            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth > 1100
                    ? 3
                    : constraints.maxWidth > 650
                    ? 2
                    : 1;

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredClasses.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    mainAxisExtent: 225,
                  ),
                  itemBuilder: (context, index) {
                    final item = filteredClasses[index];
                    return _classCard(item);
                  },
                );
              },
            ),

            if (filteredClasses.isEmpty)
              const Padding(
                padding: EdgeInsets.all(30),
                child: Center(child: Text('No classes found.')),
              ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Container(
      width: 220,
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
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                title,
                style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _classCard(SchoolClass item) {
    final percentage = item.students / item.capacity;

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
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: Color(0xFF2563EB),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      item.level,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'details') {
                    context.push('/principal/classes/${item.id}');
                  } else {
                    context.push('/principal/classes/${item.id}/sections');
                  }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'details', child: Text('View Details')),
                  PopupMenuItem(
                    value: 'sections',
                    child: Text('Manage Sections'),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              _info('Sections', '${item.sections}'),
              const SizedBox(width: 24),
              _info('Students', '${item.students}'),
              const SizedBox(width: 24),
              _info('Capacity', '${item.capacity}'),
            ],
          ),

          const SizedBox(height: 14),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: percentage.clamp(0.0, 1.0),
              minHeight: 6,
              backgroundColor: const Color(0xFFE2E8F0),
              valueColor: const AlwaysStoppedAnimation(Color(0xFF2563EB)),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            '${(percentage * 100).toStringAsFixed(0)}% capacity filled',
            style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
          ),

          const Spacer(),

          Row(
            children: [
              const Icon(
                Icons.person_outline,
                size: 16,
                color: Color(0xFF64748B),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  item.classTeacher,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF475569),
                  ),
                ),
              ),
              TextButton(
                onPressed: () =>
                    context.push('/principal/classes/${item.id}/sections'),
                child: const Text('Sections'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _info(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        Text(
          label,
          style: const TextStyle(color: Color(0xFF64748B), fontSize: 11),
        ),
      ],
    );
  }
}
