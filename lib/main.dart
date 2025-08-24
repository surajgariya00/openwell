import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'design_system/theme.dart';
import 'router/router.dart';
import 'data/hive_service.dart';
import 'data/seed.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.init();
  await seedDataIfNeeded();

  final user = Hive.box('user');
  final onboarded = (user.get('name') ?? '').toString().isNotEmpty;
  final initial = onboarded ? '/' : '/auth';

  runApp(ProviderScope(child: WellnessEnterpriseApp(initial)));
}

class WellnessEnterpriseApp extends StatefulWidget {
  final String initial;
  const WellnessEnterpriseApp(this.initial, {super.key});
  @override
  State<WellnessEnterpriseApp> createState() => _WellnessEnterpriseAppState();
}

class _WellnessEnterpriseAppState extends State<WellnessEnterpriseApp> {
  late GoRouter _router;
  @override
  void initState() {
    super.initState();
    _router = createRouter(widget.initial);
  }

  @override
  Widget build(BuildContext context) {
    final themePref = Hive.box('user').get('theme', defaultValue: 'system');
    final mode = themePref == 'light'
        ? ThemeMode.light
        : themePref == 'dark'
        ? ThemeMode.dark
        : ThemeMode.system;
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'OpenWell',
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: mode,
      routerConfig: _router,
    );
  }
}
