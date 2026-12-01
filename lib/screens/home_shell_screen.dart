import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/progress_provider.dart';
import '../widgets/sidebar_navigation.dart';
import '../widgets/top_progress_header.dart';
import 'dashboard_view.dart';
import 'day_module_view.dart';
import 'review_view.dart';

class HomeShellScreen extends StatefulWidget {
  const HomeShellScreen({super.key});

  @override
  State<HomeShellScreen> createState() => _HomeShellScreenState();
}

class _HomeShellScreenState extends State<HomeShellScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();
  int _lastNavIndex = 0;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTopIfChanged(int currentIndex) {
    if (_lastNavIndex != currentIndex) {
      _lastNavIndex = currentIndex;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            0,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();
    _scrollToTopIfChanged(progress.selectedNavIndex);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 960;

        final Widget activeView = switch (progress.selectedNavIndex) {
          0 => const DashboardView(),
          11 => const ReviewView(),
          int day when day >= 1 && day <= 10 => DayModuleView(
            key: ValueKey('module_day_$day'),
            dayNumber: day,
          ),
          _ => const DashboardView(),
        };

        return Scaffold(
          key: _scaffoldKey,
          drawer: isCompact
              ? Drawer(
                  width: 305,
                  child: SafeArea(
                    child: SidebarNavigation(
                      onItemSelected: () => Navigator.of(context).maybePop(),
                    ),
                  ),
                )
              : null,
          body: Column(
            children: [
              TopProgressHeader(
                isCompactLayout: isCompact,
                onOpenDrawer: () => _scaffoldKey.currentState?.openDrawer(),
              ),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (!isCompact) const SidebarNavigation(),
                    Expanded(
                      child: SelectionArea(
                        child: SingleChildScrollView(
                          controller: _scrollController,
                          padding: EdgeInsets.symmetric(
                            horizontal: isCompact ? 14 : 32,
                            vertical: isCompact ? 16 : 26,
                          ),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 960),
                              child: activeView,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
