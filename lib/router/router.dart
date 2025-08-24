
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../shell/login_screen.dart';
import '../router/app_shell.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/directory/directory_screen.dart';
import '../features/appointments/appointments_screen.dart';
import '../features/meds/meds_screen.dart';
import '../features/journal/journal_screen.dart';
import '../features/journal/add_entry_screen.dart';
import '../features/records/records_screen.dart';
import '../features/records/add_record_screen.dart';
import '../features/chat/chat_screen.dart';
import '../features/admin/admin_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/directory/doctor_detail_screen.dart';
import '../features/appointments/book_appointment_screen.dart';

GoRouter createRouter(String initial) => GoRouter(
  initialLocation: initial,
  routes: [
    GoRoute(path: '/auth', builder: (c, s) => const LoginScreen()),
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(path: '/', builder: (c,s)=> const DashboardScreen()),
        GoRoute(path: '/directory', builder: (c,s)=> DirectoryScreen(searchQuery: s.uri.queryParameters['q'])),
        GoRoute(path: '/doctor/:id', builder: (c,s)=> DoctorDetailScreen(id: s.pathParameters['id']!)),
        GoRoute(path: '/appointments', builder: (c,s)=> const AppointmentsScreen()),
        GoRoute(path: '/book/:id', builder: (c,s)=> BookAppointmentScreen(doctorId: s.pathParameters['id']!)),
        GoRoute(path: '/meds', builder: (c,s)=> const MedsScreen()),
        GoRoute(path: '/journal', builder: (c,s)=> const JournalScreen()),
        GoRoute(path: '/journal/add', builder: (c,s)=> const AddEntryScreen()),
        GoRoute(path: '/records', builder: (c,s)=> const RecordsScreen()),
        GoRoute(path: '/records/add', builder: (c,s)=> const AddRecordScreen()),
        GoRoute(path: '/chat', builder: (c,s)=> const ChatScreen()),
        GoRoute(path: '/admin', builder: (c,s)=> const AdminScreen()),
        GoRoute(path: '/settings', builder: (c,s)=> const SettingsScreen()),
      ],
    ),
  ],
);
