import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';

class AddSubscriptionPlanPage extends StatefulWidget {
  const AddSubscriptionPlanPage({super.key});

  @override
  State<AddSubscriptionPlanPage> createState() =>
      _AddSubscriptionPlanPageState();
}

class _AddSubscriptionPlanPageState extends State<AddSubscriptionPlanPage> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final monthlyController = TextEditingController();
  final yearlyController = TextEditingController();

  final features = <String>[];
  final featureController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    monthlyController.dispose();
    yearlyController.dispose();
    featureController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => context.go('/super-admin/plans'),
                      icon: const Icon(Icons.arrow_back),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Create Subscription Plan',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.navy,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                _section('Plan Information', [
                  _field('Plan Name', nameController),
                  _field('Description', descriptionController, maxLines: 3),
                ]),
                const SizedBox(height: 18),
                _section('Fixed Pricing', [
                  _field('Monthly Price (₹)', monthlyController, number: true),
                  _field('Yearly Price (₹)', yearlyController, number: true),
                ]),
                const SizedBox(height: 18),
                _section('Plan Features', [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: featureController,
                          decoration: const InputDecoration(
                            labelText: 'Add a feature',
                            hintText: 'e.g. Attendance management',
                            border: OutlineInputBorder(),
                          ),
                          onSubmitted: (_) => _addFeature(),
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton.filled(
                        onPressed: _addFeature,
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (features.isEmpty)
                    const Text(
                      'No features added yet.',
                      style: TextStyle(color: Colors.blueGrey, fontSize: 12),
                    ),
                  ...features.asMap().entries.map((entry) {
                    return ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(
                        Icons.check_circle_outline,
                        color: AppTheme.primary,
                      ),
                      title: Text(entry.value),
                      trailing: IconButton(
                        onPressed: () {
                          setState(() {
                            features.removeAt(entry.key);
                          });
                        },
                        icon: const Icon(Icons.close, color: Colors.red),
                      ),
                    );
                  }),
                ]),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                      onPressed: () => context.go('/super-admin/plans'),
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 12),
                    FilledButton.icon(
                      onPressed: _save,
                      icon: const Icon(Icons.save_outlined, size: 18),
                      label: const Text('Create Plan'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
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
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: AppTheme.navy,
            ),
          ),
          const SizedBox(height: 18),
          ...children,
        ],
      ),
    );
  }

  Widget _field(
    String label,
    TextEditingController controller, {
    bool number = false,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: number
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.text,
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return '$label is required';
          }

          if (number &&
              (double.tryParse(value) == null || double.parse(value) < 0)) {
            return 'Enter a valid price';
          }

          return null;
        },
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(9)),
        ),
      ),
    );
  }

  void _addFeature() {
    final feature = featureController.text.trim();

    if (feature.isEmpty) return;

    setState(() {
      features.add(feature);
      featureController.clear();
    });
  }

  void _save() {
    if (!formKey.currentState!.validate()) return;

    if (features.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add at least one plan feature.')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Demo only: plan form validated, not saved.'),
      ),
    );
  }
}
