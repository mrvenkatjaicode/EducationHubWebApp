import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';

class SubscriptionPlan {
  final String name;
  final String description;
  final String monthlyPrice;
  final String yearlyPrice;
  final List<String> features;
  final bool popular;
  final String status;

  const SubscriptionPlan({
    required this.name,
    required this.description,
    required this.monthlyPrice,
    required this.yearlyPrice,
    required this.features,
    this.popular = false,
    this.status = 'Active',
  });
}

class SubscriptionPlansPage extends StatelessWidget {
  const SubscriptionPlansPage({super.key});

  static const plans = [
    SubscriptionPlan(
      name: 'Basic',
      description: 'Essential tools for growing schools.',
      monthlyPrice: '₹1,499',
      yearlyPrice: '₹14,999',
      features: [
        'Student management',
        'Teacher management',
        'Attendance management',
        'Basic reports',
        'Email support',
      ],
    ),
    SubscriptionPlan(
      name: 'Standard',
      description: 'Everything needed to manage a school.',
      monthlyPrice: '₹2,999',
      yearlyPrice: '₹29,999',
      popular: true,
      features: [
        'Everything in Basic',
        'Fee management',
        'Examination management',
        'Timetable management',
        'Advanced reports',
        'Priority support',
      ],
    ),
    SubscriptionPlan(
      name: 'Premium',
      description: 'Complete school management experience.',
      monthlyPrice: '₹4,999',
      yearlyPrice: '₹49,999',
      features: [
        'Everything in Standard',
        'Parent and student portal',
        'Communication tools',
        'Advanced analytics',
        'Custom reports',
        'Dedicated support',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(context),
          const SizedBox(height: 24),
          _summary(),
          const SizedBox(height: 28),
          const Text(
            'Available Plans',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.navy,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Manage the subscription packages offered to schools.',
            style: TextStyle(color: Colors.blueGrey, fontSize: 12),
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 1000
                  ? 3
                  : constraints.maxWidth > 650
                  ? 2
                  : 1;

              final width =
                  (constraints.maxWidth - (columns - 1) * 18) / columns;

              return Wrap(
                spacing: 18,
                runSpacing: 18,
                children: plans.map((plan) {
                  return SizedBox(
                    width: width,
                    child: _PlanCard(plan: plan),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Subscription Plans',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.navy,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Create and manage pricing plans for schools.',
                style: TextStyle(fontSize: 13, color: Colors.blueGrey),
              ),
            ],
          ),
        ),
        FilledButton.icon(
          onPressed: () => context.go('/super-admin/plans/create'),
          icon: const Icon(Icons.add, size: 18),
          label: const Text('Create Plan'),
        ),
      ],
    );
  }

  Widget _summary() {
    const items = [
      ('Total Plans', '3', Icons.layers_outlined),
      ('Active Plans', '3', Icons.check_circle_outline),
      ('Subscribed Schools', '216', Icons.apartment_outlined),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth > 700 ? 3 : 1;
        final width = (constraints.maxWidth - (columns - 1) * 14) / columns;

        return Wrap(
          spacing: 14,
          runSpacing: 14,
          children: items.map((item) {
            return SizedBox(
              width: width,
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: AppTheme.border),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(item.$3, color: AppTheme.primary, size: 24),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.$1,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.blueGrey,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item.$2,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.navy,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class _PlanCard extends StatelessWidget {
  final SubscriptionPlan plan;

  const _PlanCard({required this.plan});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: plan.popular ? AppTheme.primary : AppTheme.border,
          width: plan.popular ? 1.5 : 1,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  plan.name,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.navy,
                  ),
                ),
              ),
              if (plan.popular)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'POPULAR',
                    style: TextStyle(
                      color: AppTheme.primary,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            plan.description,
            style: const TextStyle(color: Colors.blueGrey, fontSize: 12),
          ),
          const SizedBox(height: 22),
          const Text(
            'MONTHLY',
            style: TextStyle(
              color: Colors.blueGrey,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            plan.monthlyPrice,
            style: const TextStyle(
              color: AppTheme.navy,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            '${plan.yearlyPrice} / year',
            style: const TextStyle(color: Colors.blueGrey, fontSize: 12),
          ),
          const Divider(height: 32),
          const Text(
            'PLAN FEATURES',
            style: TextStyle(
              fontSize: 10,
              color: Colors.blueGrey,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          ...plan.features.map(
            (feature) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: Color(0xFF16A34A),
                    size: 17,
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      feature,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.navy,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => context.go(
                '/super-admin/plans/${plan.name.toLowerCase()}/edit',
              ),
              icon: const Icon(Icons.edit_outlined, size: 16),
              label: const Text('Edit Plan'),
            ),
          ),
        ],
      ),
    );
  }
}
