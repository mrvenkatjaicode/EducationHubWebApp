import 'package:flutter/material.dart';

class AddTeacherPage extends StatefulWidget {
  const AddTeacherPage({super.key});

  @override
  State<AddTeacherPage> createState() => _AddTeacherPageState();
}

class _AddTeacherPageState extends State<AddTeacherPage> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final employeeIdController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final qualificationController = TextEditingController();
  final experienceController = TextEditingController();
  final addressController = TextEditingController();

  String gender = 'Male';
  String department = 'Mathematics';
  String designation = 'Teacher';
  String employmentType = 'Full Time';

  final departments = [
    'Mathematics',
    'Science',
    'English',
    'Computer Science',
    'Social Studies',
    'Tamil',
    'Physical Education',
    'Administration',
  ];

  @override
  void dispose() {
    nameController.dispose();
    employeeIdController.dispose();
    phoneController.dispose();
    emailController.dispose();
    qualificationController.dispose();
    experienceController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Form(
              key: formKey,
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
                              'Add Teacher',
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Register a new teacher or staff member.',
                              style: TextStyle(color: Color(0xFF64748B)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  _section('Personal Information', 'Basic employee details', [
                    _field('Full Name', nameController, required: true),
                    _field('Employee ID', employeeIdController, required: true),
                    _dropdown('Gender', gender, [
                      'Male',
                      'Female',
                      'Other',
                    ], (value) => setState(() => gender = value!)),
                    _field(
                      'Mobile Number',
                      phoneController,
                      required: true,
                      keyboardType: TextInputType.phone,
                    ),
                    _field(
                      'Email Address',
                      emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    _field(
                      'Residential Address',
                      addressController,
                      maxLines: 3,
                    ),
                  ]),

                  _section(
                    'Professional Information',
                    'Department and employment details',
                    [
                      _dropdown(
                        'Department',
                        department,
                        departments,
                        (value) => setState(() => department = value!),
                      ),
                      _dropdown(
                        'Designation',
                        designation,
                        [
                          'Teacher',
                          'Senior Teacher',
                          'Head of Department',
                          'Vice Principal',
                          'Librarian',
                          'Lab Assistant',
                          'Administrative Staff',
                          'Other',
                        ],
                        (value) => setState(() => designation = value!),
                      ),
                      _dropdown(
                        'Employment Type',
                        employmentType,
                        ['Full Time', 'Part Time', 'Contract'],
                        (value) => setState(() => employmentType = value!),
                      ),
                      _field(
                        'Qualification',
                        qualificationController,
                        required: true,
                      ),
                      _field(
                        'Experience (Years)',
                        experienceController,
                        keyboardType: TextInputType.number,
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      const SizedBox(width: 12),
                      FilledButton.icon(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Teacher form completed. API integration will be added later.',
                                ),
                              ),
                            );
                          }
                        },
                        icon: const Icon(Icons.save_outlined),
                        label: const Text('Save Teacher'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _section(String title, String subtitle, List<Widget> children) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(color: Color(0xFF64748B), fontSize: 13),
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 650 ? 2 : 1;
              final width =
                  (constraints.maxWidth - (columns - 1) * 16) / columns;

              return Wrap(
                spacing: 16,
                runSpacing: 18,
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

  Widget _field(
    String label,
    TextEditingController controller, {
    bool required = false,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      validator: (value) {
        if (required && (value == null || value.trim().isEmpty)) {
          return 'Please enter $label';
        }

        if (label == 'Mobile Number' &&
            value != null &&
            !RegExp(r'^[6-9]\d{9}$').hasMatch(value)) {
          return 'Enter a valid 10-digit mobile number';
        }

        return null;
      },
    );
  }

  Widget _dropdown(
    String label,
    String value,
    List<String> items,
    ValueChanged<String?> onChanged,
  ) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      items: items.map((item) {
        return DropdownMenuItem(value: item, child: Text(item));
      }).toList(),
      onChanged: onChanged,
    );
  }
}
