import 'package:flutter/material.dart';

class AddStudentPage extends StatefulWidget {
  const AddStudentPage({super.key});

  @override
  State<AddStudentPage> createState() => _AddStudentPageState();
}

class _AddStudentPageState extends State<AddStudentPage> {
  final formKey = GlobalKey<FormState>();

  final admissionController = TextEditingController();
  final nameController = TextEditingController();
  final dobController = TextEditingController();
  final parentController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();

  String gender = 'Male';
  String selectedClass = 'Grade 1';
  String selectedSection = 'A';
  String status = 'Active';

  final classes = [for (int i = 1; i <= 12; i++) 'Grade $i'];

  @override
  void dispose() {
    admissionController.dispose();
    nameController.dispose();
    dobController.dispose();
    parentController.dispose();
    phoneController.dispose();
    emailController.dispose();
    addressController.dispose();
    super.dispose();
  }

  Future<void> selectDate() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      initialDate: DateTime(2015),
    );

    if (date != null) {
      dobController.text =
          '${date.day.toString().padLeft(2, '0')}/'
          '${date.month.toString().padLeft(2, '0')}/'
          '${date.year}';
    }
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
                              'Add Student',
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Register a new student in your school.',
                              style: TextStyle(color: Color(0xFF64748B)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  _section(
                    title: 'Student Information',
                    subtitle: 'Basic personal details',
                    children: [
                      _field(
                        'Admission Number',
                        admissionController,
                        required: true,
                      ),
                      _field('Full Name', nameController, required: true),
                      _field(
                        'Date of Birth',
                        dobController,
                        required: true,
                        readOnly: true,
                        suffix: IconButton(
                          icon: const Icon(Icons.calendar_month),
                          onPressed: selectDate,
                        ),
                      ),
                      _dropdown('Gender', gender, [
                        'Male',
                        'Female',
                        'Other',
                      ], (value) => setState(() => gender = value!)),
                    ],
                  ),

                  _section(
                    title: 'Academic Information',
                    subtitle: 'Class and section assignment',
                    children: [
                      _dropdown(
                        'Class',
                        selectedClass,
                        classes,
                        (value) => setState(() => selectedClass = value!),
                      ),
                      _dropdown(
                        'Section',
                        selectedSection,
                        ['A', 'B', 'C', 'D'],
                        (value) => setState(() => selectedSection = value!),
                      ),
                      _dropdown(
                        'Student Status',
                        status,
                        ['Active', 'Inactive'],
                        (value) => setState(() => status = value!),
                      ),
                    ],
                  ),

                  _section(
                    title: 'Parent / Guardian Information',
                    subtitle: 'Primary contact details',
                    children: [
                      _field(
                        'Parent / Guardian Name',
                        parentController,
                        required: true,
                      ),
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
                    ],
                  ),

                  const SizedBox(height: 20),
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
                                  'Student form completed. API integration will be added later.',
                                ),
                              ),
                            );
                          }
                        },
                        icon: const Icon(Icons.save_outlined),
                        label: const Text('Save Student'),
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

  Widget _section({
    required String title,
    required String subtitle,
    required List<Widget> children,
  }) {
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
    bool readOnly = false,
    int maxLines = 1,
    TextInputType? keyboardType,
    Widget? suffix,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: readOnly,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: suffix,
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
