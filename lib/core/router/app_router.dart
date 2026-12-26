import 'package:education_hub_web_app/features/authentication/presentation/pages/login_page.dart';
import 'package:education_hub_web_app/features/principal/presentation/pages/add_student_page.dart';
import 'package:education_hub_web_app/features/principal/presentation/pages/add_teacher_page.dart';
import 'package:education_hub_web_app/features/principal/presentation/pages/classes_page.dart';
import 'package:education_hub_web_app/features/principal/presentation/pages/edit_student_page.dart';
import 'package:education_hub_web_app/features/principal/presentation/pages/edit_teacher_page.dart';
import 'package:education_hub_web_app/features/principal/presentation/pages/student_details_page.dart';
import 'package:education_hub_web_app/features/principal/presentation/pages/students_page.dart';
import 'package:education_hub_web_app/features/principal/presentation/pages/teacher_details_page.dart';
import 'package:education_hub_web_app/features/principal/presentation/pages/teachers_page.dart';
import 'package:education_hub_web_app/features/super_admin/presentation/pages/add_principal_page.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/presentation/pages/add_school_page.dart';
import 'package:education_hub_web_app/features/super_admin/presentation/pages/add_subscription_plan_page.dart';
import 'package:education_hub_web_app/features/super_admin/presentation/pages/edit_school_page.dart';
import 'package:education_hub_web_app/features/super_admin/presentation/pages/payments_page.dart';
import 'package:education_hub_web_app/features/super_admin/presentation/pages/school_details_page.dart';
import 'package:education_hub_web_app/features/super_admin/school_dashboard/presentation/pages/schools_page.dart';
import 'package:education_hub_web_app/features/super_admin/presentation/pages/staff_access_page.dart';
import 'package:education_hub_web_app/features/super_admin/presentation/pages/subscription_plans_page.dart';
import 'package:education_hub_web_app/features/super_admin/presentation/pages/subscriptions_page.dart';
import 'package:go_router/go_router.dart';

import '../../shared/layouts/app_shell.dart';
import '../../features/super_admin/presentation/pages/super_admin_dashboard.dart';
import '../../features/principal/presentation/pages/principal_dashboard.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    // LOGIN — WITHOUT SIDEBAR AND TOPBAR
    GoRoute(path: '/login', builder: (context, state) => const LoginPage()),

    // APPLICATION ROUTES — WITH SIDEBAR AND TOPBAR
    ShellRoute(
      builder: (context, state, child) {
        final isPrincipal = state.uri.path.startsWith('/principal');

        return AppShell(
          selectedRole: isPrincipal ? 'Principal' : 'Super Admin',
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: '/super-admin/dashboard',
          builder: (context, state) => const SuperAdminDashboard(),
        ),
        GoRoute(
          path: '/principal/dashboard',
          builder: (context, state) => const PrincipalDashboard(),
        ),

        // SCHOOL MANAGEMENT
        GoRoute(
          path: '/super-admin/schools',
          builder: (context, state) => const SchoolsPage(),
        ),
        GoRoute(
          path: '/super-admin/schools/create',
          builder: (context, state) => const AddSchoolPage(),
        ),
        GoRoute(
          path: '/super-admin/schools/:schoolId',
          builder: (context, state) =>
              SchoolDetailsPage(schoolId: state.pathParameters['schoolId']!),
        ),
        GoRoute(
          path: '/super-admin/schools/:schoolId/edit',
          builder: (context, state) =>
              EditSchoolPage(schoolId: state.pathParameters['schoolId']!),
        ),
        GoRoute(
          path: '/super-admin/schools/:schoolId/staff',
          builder: (context, state) =>
              StaffAccessPage(schoolId: state.pathParameters['schoolId']!),
        ),
        GoRoute(
          path: '/super-admin/schools/:schoolId/add-principal',
          builder: (context, state) =>
              AddPrincipalPage(schoolId: state.pathParameters['schoolId']!),
        ),

        // SUBSCRIPTIONS
        GoRoute(
          path: '/super-admin/plans',
          builder: (context, state) => const SubscriptionPlansPage(),
        ),
        GoRoute(
          path: '/super-admin/plans/create',
          builder: (context, state) => const AddSubscriptionPlanPage(),
        ),
        GoRoute(
          path: '/super-admin/subscriptions',
          builder: (context, state) => const SubscriptionsPage(),
        ),
        GoRoute(
          path: '/super-admin/payments',
          builder: (context, state) => const PaymentsPage(),
        ),

        // STUDENTS
        GoRoute(
          path: '/principal/students',
          builder: (context, state) => const StudentsPage(),
        ),
        GoRoute(
          path: '/principal/students/create',
          builder: (context, state) => const AddStudentPage(),
        ),
        GoRoute(
          path: '/principal/students/:studentId/edit',
          builder: (context, state) =>
              EditStudentPage(studentId: state.pathParameters['studentId']!),
        ),
        GoRoute(
          path: '/principal/students/:studentId',
          builder: (context, state) =>
              StudentDetailsPage(studentId: state.pathParameters['studentId']!),
        ),

        // TEACHERS
        GoRoute(
          path: '/principal/teachers',
          builder: (context, state) => const TeachersPage(),
        ),
        GoRoute(
          path: '/principal/teachers/create',
          builder: (context, state) => const AddTeacherPage(),
        ),
        GoRoute(
          path: '/principal/teachers/:teacherId/edit',
          builder: (context, state) =>
              EditTeacherPage(teacherId: state.pathParameters['teacherId']!),
        ),
        GoRoute(
          path: '/principal/teachers/:teacherId',
          builder: (context, state) =>
              TeacherDetailsPage(teacherId: state.pathParameters['teacherId']!),
        ),

        // CLASSES & SECTIONS
        GoRoute(
          path: '/principal/classes',
          builder: (context, state) => const ClassesPage(),
        ),
      ],
    ),
  ],
);
