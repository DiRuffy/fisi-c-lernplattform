import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/curriculum_data.dart';
import '../models/course_models.dart';

class ProgressProvider extends ChangeNotifier {
  static const String _keyCompleted = 'fisi_c_completed_exercises';
  static const String _keyReview = 'fisi_c_review_exercises';
  static const String _keyBonusXp = 'fisi_c_bonus_xp';
  static const String _keyStreak = 'fisi_c_streak_days';
  static const String _keyLastDate = 'fisi_c_last_study_date';
  static const String _keyDarkMode = 'fisi_c_dark_mode';
  static const String _keySelectedNav = 'fisi_c_selected_nav';

  SharedPreferences? _prefs;
  bool _initialized = false;

  final Set<String> _completedIds = {};
  final Set<String> _reviewIds = {};
  int _bonusXp = 0;
  int _streakDays = 0;
  String? _lastStudyDate;
  bool _isDarkMode = true; // Standard: dunkles Entwickler-Theme
  int _selectedNavIndex = 0; // 0 = Dashboard, 1..10 = Tag 1..10, 11 = Wiederholung

  bool get isInitialized => _initialized;
  bool get isDarkMode => _isDarkMode;
  int get selectedNavIndex => _selectedNavIndex;
  int get streakDays => _streakDays;

  Set<String> get completedExerciseIds => Set.unmodifiable(_completedIds);
  Set<String> get reviewExerciseIds => Set.unmodifiable(_reviewIds);

  List<Exercise> get reviewExercises => _reviewIds
      .map(CurriculumData.findExerciseById)
      .whereType<Exercise>()
      .toList(growable: false);

  Future<void> loadFromPrefs([SharedPreferences? injectedPrefs]) async {
    _prefs = injectedPrefs ?? await SharedPreferences.getInstance();
    _completedIds
      ..clear()
      ..addAll(_prefs?.getStringList(_keyCompleted) ?? const []);
    _reviewIds
      ..clear()
      ..addAll(_prefs?.getStringList(_keyReview) ?? const []);
    _bonusXp = _prefs?.getInt(_keyBonusXp) ?? 0;
    _streakDays = _prefs?.getInt(_keyStreak) ?? 0;
    _lastStudyDate = _prefs?.getString(_keyLastDate);
    _isDarkMode = _prefs?.getBool(_keyDarkMode) ?? true;
    _selectedNavIndex = _prefs?.getInt(_keySelectedNav) ?? 0;

    _validateStreakOnStartup();
    _initialized = true;
    notifyListeners();
  }

  void _validateStreakOnStartup() {
    if (_lastStudyDate == null) return;
    final last = DateTime.tryParse(_lastStudyDate!);
    if (last == null) return;
    final now = DateTime.now();
    final todayDate = DateTime(now.year, now.month, now.day);
    final lastDate = DateTime(last.year, last.month, last.day);
    final diff = todayDate.difference(lastDate).inDays;
    if (diff > 1) {
      _streakDays = 0;
      _prefs?.setInt(_keyStreak, 0);
    }
  }

  void _recordStudyActivityToday() {
    final now = DateTime.now();
    final todayIso =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    if (_lastStudyDate == todayIso) {
      if (_streakDays == 0) {
        _streakDays = 1;
        _prefs?.setInt(_keyStreak, _streakDays);
      }
      return;
    }

    if (_lastStudyDate != null) {
      final last = DateTime.tryParse(_lastStudyDate!);
      if (last != null) {
        final todayDate = DateTime(now.year, now.month, now.day);
        final lastDate = DateTime(last.year, last.month, last.day);
        final diff = todayDate.difference(lastDate).inDays;
        if (diff == 1) {
          _streakDays += 1;
        } else {
          _streakDays = 1;
        }
      } else {
        _streakDays = 1;
      }
    } else {
      _streakDays = 1;
    }

    _lastStudyDate = todayIso;
    _prefs?.setInt(_keyStreak, _streakDays);
    _prefs?.setString(_keyLastDate, todayIso);
  }

  void selectNavIndex(int index) {
    if (_selectedNavIndex == index) return;
    _selectedNavIndex = index;
    _prefs?.setInt(_keySelectedNav, index);
    notifyListeners();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    _prefs?.setBool(_keyDarkMode, _isDarkMode);
    notifyListeners();
  }

  bool isExerciseCompleted(String exerciseId) => _completedIds.contains(exerciseId);

  bool isExerciseInReview(String exerciseId) => _reviewIds.contains(exerciseId);

  void markExerciseCompleted(String exerciseId, {bool solvedInReview = false}) {
    final added = _completedIds.add(exerciseId);
    if (solvedInReview && _reviewIds.remove(exerciseId)) {
      _bonusXp += 10; // Kleiner Wiederholungs-Bonus für Spaced Repetition!
      _prefs?.setInt(_keyBonusXp, _bonusXp);
      _prefs?.setStringList(_keyReview, _reviewIds.toList());
    }
    _recordStudyActivityToday();
    if (added) {
      _prefs?.setStringList(_keyCompleted, _completedIds.toList());
    }
    notifyListeners();
  }

  void toggleIdePracticeCompleted(String exerciseId, bool completed) {
    if (completed) {
      markExerciseCompleted(exerciseId);
    } else {
      if (_completedIds.remove(exerciseId)) {
        _prefs?.setStringList(_keyCompleted, _completedIds.toList());
        notifyListeners();
      }
    }
  }

  void recordWrongAttempt(String exerciseId) {
    _recordStudyActivityToday();
    if (_reviewIds.add(exerciseId)) {
      _prefs?.setStringList(_keyReview, _reviewIds.toList());
      notifyListeners();
    }
  }

  void removeFromReview(String exerciseId) {
    if (_reviewIds.remove(exerciseId)) {
      _prefs?.setStringList(_keyReview, _reviewIds.toList());
      notifyListeners();
    }
  }

  int get solvedExercisesCount => _completedIds.length;

  int get totalExercisesCount => CurriculumData.totalExercises;

  double get overallProgress {
    final total = totalExercisesCount;
    if (total == 0) return 0.0;
    return (solvedExercisesCount / total).clamp(0.0, 1.0);
  }

  int get overallPercentage => (overallProgress * 100).round();

  int solvedCountForDay(int dayNumber) {
    final day = CurriculumData.getDay(dayNumber);
    return day.exercises.where((e) => _completedIds.contains(e.id)).length;
  }

  double dayProgress(int dayNumber) {
    final day = CurriculumData.getDay(dayNumber);
    if (day.exercises.isEmpty) return 0.0;
    return (solvedCountForDay(dayNumber) / day.exercises.length).clamp(0.0, 1.0);
  }

  int dayPercentage(int dayNumber) => (dayProgress(dayNumber) * 100).round();

  ModuleStatus dayStatus(int dayNumber) {
    final day = CurriculumData.getDay(dayNumber);
    final solved = solvedCountForDay(dayNumber);
    if (solved == 0) return ModuleStatus.open;
    if (solved >= day.exercises.length) return ModuleStatus.completed;
    return ModuleStatus.inProgress;
  }

  String dayStatusLabel(int dayNumber) => switch (dayStatus(dayNumber)) {
    ModuleStatus.open => 'Offen',
    ModuleStatus.inProgress => 'In Bearbeitung',
    ModuleStatus.completed => 'Abgeschlossen',
  };

  int get completedDaysCount => CurriculumData.days
      .where((d) => dayStatus(d.dayNumber) == ModuleStatus.completed)
      .length;

  int get earnedXp {
    int base = 0;
    for (final ex in CurriculumData.allExercises) {
      if (_completedIds.contains(ex.id)) {
        base += ex.xp;
      }
    }
    return base + _bonusXp;
  }

  /// Empfiehlt den nächsten noch nicht vollständig abgeschlossenen Kurstag (1..10).
  int get recommendedNextDay {
    for (final day in CurriculumData.days) {
      if (dayStatus(day.dayNumber) != ModuleStatus.completed) {
        return day.dayNumber;
      }
    }
    return 10;
  }

  LearnerRank get currentRank {
    final xp = earnedXp;
    if (xp >= 1450) {
      return const LearnerRank(
        title: 'FiSi C-Profi',
        badgeEmoji: '🏆',
        minXp: 1450,
        nextRankXp: null,
        nextRankTitle: null,
      );
    } else if (xp >= 1000) {
      return const LearnerRank(
        title: 'Pointer-Versteher',
        badgeEmoji: '🧭',
        minXp: 1000,
        nextRankXp: 1450,
        nextRankTitle: 'FiSi C-Profi',
      );
    } else if (xp >= 550) {
      return const LearnerRank(
        title: 'Speicher-Architekt',
        badgeEmoji: '🧠',
        minXp: 550,
        nextRankXp: 1000,
        nextRankTitle: 'Pointer-Versteher',
      );
    } else if (xp >= 200) {
      return const LearnerRank(
        title: 'Syntax-Jäger',
        badgeEmoji: '⚡',
        minXp: 200,
        nextRankXp: 550,
        nextRankTitle: 'Speicher-Architekt',
      );
    } else {
      return const LearnerRank(
        title: 'C-Azubi',
        badgeEmoji: '🌱',
        minXp: 0,
        nextRankXp: 200,
        nextRankTitle: 'Syntax-Jäger',
      );
    }
  }

  double get rankProgress {
    final rank = currentRank;
    if (rank.nextRankXp == null) return 1.0;
    final span = rank.nextRankXp! - rank.minXp;
    if (span <= 0) return 1.0;
    return ((earnedXp - rank.minXp) / span).clamp(0.0, 1.0);
  }

  Future<void> resetDay(int dayNumber) async {
    final day = CurriculumData.getDay(dayNumber);
    for (final ex in day.exercises) {
      _completedIds.remove(ex.id);
      _reviewIds.remove(ex.id);
    }
    await _prefs?.setStringList(_keyCompleted, _completedIds.toList());
    await _prefs?.setStringList(_keyReview, _reviewIds.toList());
    notifyListeners();
  }

  Future<void> resetAllProgress() async {
    _completedIds.clear();
    _reviewIds.clear();
    _bonusXp = 0;
    _streakDays = 0;
    _lastStudyDate = null;
    await _prefs?.remove(_keyCompleted);
    await _prefs?.remove(_keyReview);
    await _prefs?.remove(_keyBonusXp);
    await _prefs?.remove(_keyStreak);
    await _prefs?.remove(_keyLastDate);
    notifyListeners();
  }
}
