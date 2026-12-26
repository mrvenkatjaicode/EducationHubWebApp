import 'package:education_hub_web_app/core/constants/app_constants.dart';
import 'package:education_hub_web_app/core/di/injection.dart';
import 'package:education_hub_web_app/features/super_admin/presentation/pages/widgets/school_status_badge.dart';
import 'package:education_hub_web_app/features/super_admin/school_dashboard/data/model/school_list_response_model.dart';
import 'package:education_hub_web_app/features/super_admin/school_dashboard/presentation/bloc/school_page_bloc.dart';
import 'package:education_hub_web_app/features/super_admin/school_dashboard/presentation/bloc/school_page_event.dart';
import 'package:education_hub_web_app/features/super_admin/school_dashboard/presentation/bloc/school_page_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/theme/app_theme.dart';

class School {
  final String name;
  final String code;
  final String location;
  final String contact;
  final String plan;
  final String status;

  const School({
    required this.name,
    required this.code,
    required this.location,
    required this.contact,
    required this.plan,
    required this.status,
  });
}

class SchoolsPage extends StatefulWidget {
  const SchoolsPage({super.key});

  @override
  State<SchoolsPage> createState() => _SchoolsPageState();
}

class _SchoolsPageState extends State<SchoolsPage> {
  final TextEditingController searchController = TextEditingController();

  String selectedStatus = 'All';

  List<SchoolListResponse> schoolList = [];

  // final List<School> schools = const [
  //   School(
  //     name: 'Green Valley Matric School',
  //     code: 'SCH-1001',
  //     location: 'Chennai',
  //     contact: '+91 98765 43210',
  //     plan: 'Premium',
  //     status: 'Active',
  //   ),
  //   School(
  //     name: 'Bright Future Academy',
  //     code: 'SCH-1002',
  //     location: 'Coimbatore',
  //     contact: '+91 98765 12345',
  //     plan: 'Standard',
  //     status: 'Active',
  //   ),
  //   School(
  //     name: 'Sunrise International School',
  //     code: 'SCH-1003',
  //     location: 'Madurai',
  //     contact: '+91 98765 67890',
  //     plan: 'Basic',
  //     status: 'Pending',
  //   ),
  //   School(
  //     name: 'Little Stars Public School',
  //     code: 'SCH-1004',
  //     location: 'Puducherry',
  //     contact: '+91 98765 98765',
  //     plan: 'Premium',
  //     status: 'Suspended',
  //   ),
  //   School(
  //     name: 'Oakwood Higher Secondary School',
  //     code: 'SCH-1005',
  //     location: 'Salem',
  //     contact: '+91 98765 45678',
  //     plan: 'Standard',
  //     status: 'Active',
  //   ),
  // ];

  List<SchoolListResponse> get filteredSchools {
    final query = searchController.text.trim().toLowerCase();

    return schoolList.where((school) {
      final matchesSearch =
          school.name.toLowerCase().contains(query) ||
          school.schoolCode.toLowerCase().contains(query) ||
          school.address.toLowerCase().contains(query);

      final matchesStatus = selectedStatus == 'All' || school.isActive;

      return matchesSearch && matchesStatus;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Injection.getSchoolPageBloc(),
      child: BlocConsumer<SchoolPageBloc, SchoolPageState>(
        listener: (context, state) {
          if (state is TokenSuccess) {
            AppConstants.token = state.token ?? '';
            context.read<SchoolPageBloc>().add(
              GetSchoolListEvent(AppConstants.token),
            );
          }
          if (state is SchoolPageErrorState) {
            debugPrint('Error: ${state.message}');
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
          if (state is SchoolPageSuccess) {
            schoolList = state.schoolList;
          }
        },
        builder: (context, state) {
          if (state is SchoolPageInitial) {
            context.read<SchoolPageBloc>().add(GetTokenEvent());
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 24),
                _buildSummary(),
                const SizedBox(height: 24),
                _buildSchoolTable(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'All Schools',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.navy,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Manage all schools registered on EducationHub.',
                style: TextStyle(fontSize: 13, color: Colors.blueGrey),
              ),
            ],
          ),
        ),
        FilledButton.icon(
          onPressed: () => context.go('/super-admin/schools/create'),
          icon: const Icon(Icons.add, size: 18),
          label: const Text('Add School'),
        ),
      ],
    );
  }

  Widget _buildSummary() {
    final items = [
      ('Total Schools', '248', Icons.apartment_outlined),
      ('Active', '216', Icons.check_circle_outline),
      ('Pending', '18', Icons.pending_outlined),
      ('Suspended', '14', Icons.block_outlined),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth > 900
            ? 4
            : constraints.maxWidth > 550
            ? 2
            : 1;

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
                    Icon(item.$3, color: AppTheme.primary, size: 23),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.$1,
                            style: const TextStyle(
                              color: Colors.blueGrey,
                              fontSize: 12,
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

  Widget _buildSchoolTable() {
    final result = filteredSchools;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppTheme.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'School Directory',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.navy,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'View and manage registered schools.',
            style: TextStyle(fontSize: 12, color: Colors.blueGrey),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              SizedBox(
                width: 280,
                child: TextField(
                  controller: searchController,
                  onChanged: (value) {},
                  decoration: InputDecoration(
                    hintText: 'Search schools...',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 170,
                child: DropdownButtonFormField<String>(
                  initialValue: selectedStatus,
                  decoration: InputDecoration(
                    labelText: 'Status',
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  items: ['All', 'Active', 'Pending', 'Suspended']
                      .map(
                        (status) => DropdownMenuItem(
                          value: status,
                          child: Text(status),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => selectedStatus = value);
                    }
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(const Color(0xFFF8FAFC)),
              columnSpacing: 35,
              columns: const [
                DataColumn(label: Text('School')),
                DataColumn(label: Text('Location')),
                DataColumn(label: Text('Contact')),
                DataColumn(label: Text('School Type')),
                DataColumn(label: Text('Status')),
                DataColumn(label: Text('Actions')),
              ],
              rows: result.map((school) {
                return DataRow(
                  cells: [
                    DataCell(
                      SizedBox(
                        width: 190,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              school.name,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                            Text(
                              school.schoolCode,
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.blueGrey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    DataCell(Text(school.address)),
                    DataCell(Text(school.phone)),
                    DataCell(Text(school.schoolType)),
                    DataCell(
                      SchoolStatusBadge(
                        status: school.isActive ? 'Active' : 'Inactive',
                      ),
                    ),
                    DataCell(
                      PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'view') {
                            context.go(
                              '/super-admin/schools/${school.schoolCode}',
                            );
                          } else if (value == 'edit') {
                            context.go(
                              '/super-admin/schools/${school.schoolCode}/edit',
                            );
                          }
                        },
                        itemBuilder: (context) => const [
                          PopupMenuItem(
                            value: 'view',
                            child: Text('View details'),
                          ),
                          PopupMenuItem(
                            value: 'edit',
                            child: Text('Edit school'),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
          if (result.isEmpty)
            const Padding(
              padding: EdgeInsets.all(30),
              child: Center(child: Text('No schools found.')),
            ),
          const SizedBox(height: 12),
          Text(
            'Showing ${result.length} of ${schoolList.length} demo schools',
            style: const TextStyle(color: Colors.blueGrey, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
