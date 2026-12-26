import 'package:education_hub_web_app/core/di/injection.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/data/model/save_school_request_model.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/presentation/bloc/add_school_bloc.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/presentation/bloc/add_school_event.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/presentation/bloc/add_school_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/theme/app_theme.dart';

class AddSchoolPage extends StatefulWidget {
  const AddSchoolPage({super.key});

  @override
  State<AddSchoolPage> createState() => _AddSchoolPageState();
}

class _AddSchoolPageState extends State<AddSchoolPage> {
  final _formKey = GlobalKey<FormState>();

  final _schoolName = TextEditingController();
  final _schoolCode = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _city = TextEditingController();
  final _state = TextEditingController();
  final _principal = TextEditingController();

  String schoolType = 'Matriculation';
  String plan = 'Standard';

  @override
  void dispose() {
    _schoolName.dispose();
    _schoolCode.dispose();
    _email.dispose();
    _phone.dispose();
    _address.dispose();
    _city.dispose();
    _state.dispose();
    _principal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Injection.addSchoolBloc(),
      child: BlocConsumer<AddSchoolBloc, AddSchoolState>(
        listener: (context, state) {
          if (state is AddSchoolErrorState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          } else if (state is AddSchoolSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('School added successfully!')),
            );
            context.go('/super-admin/schools');
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1000),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _header(),
                      const SizedBox(height: 25),
                      _section(
                        title: 'Basic Information',
                        subtitle:
                            'Enter the school identity and contact details.',
                        children: [
                          _field('School Name', _schoolName),
                          _field('School Code', _schoolCode),
                          _dropdown('School Type', schoolType, [
                            'Matriculation',
                            'CBSE',
                            'ICSE',
                            'State Board',
                            'International',
                          ], (value) => setState(() => schoolType = value!)),
                          _field('Principal Name', _principal),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _section(
                        title: 'Contact Information',
                        subtitle: 'School address and communication details.',
                        children: [
                          _field(
                            'Email Address',
                            _email,
                            type: TextInputType.emailAddress,
                          ),
                          _field(
                            'Phone Number',
                            _phone,
                            type: TextInputType.phone,
                          ),
                          _field('Address', _address, fullWidth: true),
                          _field('City', _city),
                          _field('State', _state),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _section(
                        title: 'Subscription',
                        subtitle: 'Choose the initial subscription plan.',
                        children: [
                          _dropdown('Subscription Plan', plan, [
                            'Basic',
                            'Standard',
                            'Premium',
                          ], (value) => setState(() => plan = value!)),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          OutlinedButton(
                            onPressed: () => context.go('/super-admin/schools'),
                            child: const Text('Cancel'),
                          ),
                          const SizedBox(width: 12),
                          FilledButton.icon(
                            onPressed: () =>
                                _saveSchool(context.read<AddSchoolBloc>()),
                            icon: const Icon(Icons.add, size: 18),
                            label: const Text('Create School'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _header() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => context.go('/super-admin/schools'),
              icon: const Icon(Icons.arrow_back),
            ),
            const SizedBox(width: 8),
            const Text(
              'Add New School',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: AppTheme.navy,
              ),
            ),
          ],
        ),
        const Padding(
          padding: EdgeInsets.only(left: 56),
          child: Text(
            'Register a new school on the EducationHub platform.',
            style: TextStyle(color: Colors.blueGrey, fontSize: 13),
          ),
        ),
      ],
    );
  }

  Widget _section({
    required String title,
    required String subtitle,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppTheme.border),
        borderRadius: BorderRadius.circular(12),
      ),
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
            style: const TextStyle(color: Colors.blueGrey, fontSize: 12),
          ),
          const SizedBox(height: 22),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 600 ? 2 : 1;
              const spacing = 18.0;
              final width =
                  (constraints.maxWidth - (columns - 1) * spacing) / columns;

              return Wrap(
                spacing: spacing,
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
    TextInputType type = TextInputType.text,
    bool fullWidth = false,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: type,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return '$label is required';
        }

        if (type == TextInputType.emailAddress &&
            !RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())) {
          return 'Enter a valid email address';
        }

        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        hintText: 'Enter $label',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(9)),
      ),
    );
  }

  Widget _dropdown(
    String label,
    String value,
    List<String> options,
    ValueChanged<String?> onChanged,
  ) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(9)),
      ),
      items: options.map((option) {
        return DropdownMenuItem(value: option, child: Text(option));
      }).toList(),
      onChanged: onChanged,
    );
  }

  void _saveSchool(AddSchoolBloc bloc) {
    if (!_formKey.currentState!.validate()) return;

    bloc.add(
      SaveSchoolEvent(
        saveSchoolRequestModel: SaveSchoolRequestModel(
          name: _schoolName.text.trim(),
          schoolCode: _schoolCode.text.trim(),
          email: _email.text.trim(),
          phone: _phone.text.trim(),
          address: _address.text.trim(),
          schoolType: schoolType,
        ),
      ),
    );
  }
}
