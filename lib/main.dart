import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'providers/progress_provider.dart';
import 'screens/home_shell_screen.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final progressProvider = ProgressProvider();
  await progressProvider.loadFromPrefs();
  runApp(FisiCLernplattformApp(progressProvider: progressProvider));
}

class FisiCLernplattformApp extends StatelessWidget {
  final ProgressProvider progressProvider;

  const FisiCLernplattformApp({
    super.key,
    required this.progressProvider,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ProgressProvider>.value(
      value: progressProvider,
      child: Consumer<ProgressProvider>(
        builder: (context, progress, _) {
          return MaterialApp(
            title: 'Grundlagen Programmieren mit C – FiSi 10-Tage-Kurs',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: progress.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            home: const HomeShellScreen(),
          );
        },
      ),
    );
  }
}
