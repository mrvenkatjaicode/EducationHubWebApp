import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class AppSidebar extends StatelessWidget {
  final bool isExpanded;
  final String selectedRole;
  final String currentRoute;
  final Function(String) onNavigate;

  const AppSidebar({
    super.key,
    required this.isExpanded,
    required this.selectedRole,
    required this.currentRoute,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final isSuperAdmin = selectedRole == 'Super Admin';

    final menuItems = isSuperAdmin
        ? [
            {
              'title': 'Dashboard',
              'icon': Icons.dashboard_outlined,
              'route': '/super-admin/dashboard',
            },
            {
              'title': 'Schools',
              'icon': Icons.apartment_outlined,
              'route': '/super-admin/schools',
            },
            {
              'title': 'Plans',
              'icon': Icons.layers_outlined,
              'route': '/super-admin/plans',
            },
            {
              'title': 'Subscriptions',
              'icon': Icons.card_membership_outlined,
              'route': '/super-admin/subscriptions',
            },
            {
              'title': 'Payments',
              'icon': Icons.payments_outlined,
              'route': '/super-admin/payments',
            },
            {
              'title': 'Analytics',
              'icon': Icons.analytics_outlined,
              'route': '/super-admin/analytics',
            },
            {
              'title': 'Users',
              'icon': Icons.people_outline,
              'route': '/super-admin/users',
            },
            {
              'title': 'Settings',
              'icon': Icons.settings_outlined,
              'route': '/super-admin/settings',
            },
          ]
        : [
            {
              'title': 'Dashboard',
              'icon': Icons.dashboard_outlined,
              'route': '/principal/dashboard',
            },
            {
              'title': 'Students',
              'icon': Icons.school_outlined,
              'route': '/principal/students',
            },
            {
              'title': 'Teachers',
              'icon': Icons.people_outline,
              'route': '/principal/teachers',
            },
            {
              'title': 'Attendance',
              'icon': Icons.fact_check_outlined,
              'route': '/principal/attendance',
            },
            {
              'title': 'Academics',
              'icon': Icons.menu_book_outlined,
              'route': '/principal/academics',
            },
            {
              'title': 'Fees',
              'icon': Icons.payments_outlined,
              'route': '/principal/fees',
            },
            {
              'title': 'Examinations',
              'icon': Icons.assignment_outlined,
              'route': '/principal/examinations',
            },
            {
              'title': 'Reports',
              'icon': Icons.bar_chart_outlined,
              'route': '/principal/reports',
            },
            {
              'title': 'Settings',
              'icon': Icons.settings_outlined,
              'route': '/principal/settings',
            },
          ];

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: isExpanded ? 250 : 76,
      color: Colors.white,
      child: Column(
        children: [
          const SizedBox(height: 22),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.school_rounded, color: Colors.white),
                ),
                if (isExpanded) ...[
                  const SizedBox(width: 12),
                  const Text(
                    'EducationHub',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.navy,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 35),
          if (isExpanded)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  isSuperAdmin ? 'PLATFORM' : 'SCHOOL MANAGEMENT',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: menuItems.map((item) {
                final selected = currentRoute == item['route'];

                return Tooltip(
                  message: isExpanded ? '' : item['title'] as String,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 5),
                    decoration: BoxDecoration(
                      color: selected
                          ? const Color(0xFFEFF6FF)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () => onNavigate(item['route'] as String),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 13,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              item['icon'] as IconData,
                              size: 21,
                              color: selected
                                  ? AppTheme.primary
                                  : Colors.blueGrey,
                            ),
                            if (isExpanded) ...[
                              const SizedBox(width: 13),
                              Expanded(
                                child: Text(
                                  item['title'] as String,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: selected
                                        ? FontWeight.w600
                                        : FontWeight.w500,
                                    color: selected
                                        ? AppTheme.primary
                                        : AppTheme.navy,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const Divider(color: AppTheme.border),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                const Icon(Icons.help_outline, color: Colors.blueGrey),
                if (isExpanded) ...[
                  const SizedBox(width: 12),
                  const Text('Help & Support'),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
