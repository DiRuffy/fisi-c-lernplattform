import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/progress_provider.dart';
import '../widgets/confetti_overlay.dart';
import '../widgets/sidebar_navigation.dart';
import '../widgets/top_progress_header.dart';
import 'arcade_view.dart';
import 'cheatsheet_view.dart';
import 'dashboard_view.dart';
import 'day_module_view.dart';
import 'format_specifiers_view.dart';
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
  int _lastShownCelebration = 0;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _handlePostFrameUpdates(ProgressProvider progress) {
    if (_lastNavIndex != progress.selectedNavIndex) {
      _lastNavIndex = progress.selectedNavIndex;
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

    if (progress.celebrationSerial > _lastShownCelebration &&
        progress.lastCelebrationMessage != null) {
      _lastShownCelebration = progress.celebrationSerial;
      final msg = progress.lastCelebrationMessage!;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 4),
            backgroundColor: const Color(0xFF065F46),
            content: Row(
              children: [
                const Icon(Icons.emoji_events_rounded, color: Color(0xFFFBBF24)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    msg,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();
    _handlePostFrameUpdates(progress);

    return ConfettiBurstOverlay(
      triggerSerial: progress.celebrationSerial,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxWidth < 960;

          final Widget activeView = switch (progress.selectedNavIndex) {
            0 => const DashboardView(),
            9 => const ArcadeView(),
            10 => const CheatsheetView(),
            11 => const ReviewView(),
            12 => const FormatSpecifiersView(),
            int ch when ch >= 1 && ch <= 8 => DayModuleView(
              key: ValueKey('module_chapter_$ch'),
              dayNumber: ch,
            ),
            _ => const DashboardView(),
          };

          return Scaffold(
            key: _scaffoldKey,
            drawer: isCompact
                ? Drawer(
                    width: 310,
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
      ),
    );
  }
}
