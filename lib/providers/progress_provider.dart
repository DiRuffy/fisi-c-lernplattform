import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/arcade_data.dart';
import '../data/curriculum_data.dart';
import '../models/course_models.dart';

class ProgressProvider extends ChangeNotifier {
  static const String _keyCompleted = 'b125_completed_exercises';
  static const String _keyReview = 'b125_review_exercises';
  static const String _keyBonusXp = 'b125_bonus_xp';
  static const String _keyStreak = 'b125_streak_days';
  static const String _keyLastDate = 'b125_last_study_date';
  static const String _keyDarkMode = 'b125_dark_mode';
  static const String _keySelectedNav = 'b125_selected_nav';
  static const String _keyAchievements = 'b125_achievements';
  static const String _keyBestCombo = 'b125_best_combo';
  static const String _keyBouncerHigh = 'b125_bouncer_high';
  static const String _keyFormatterHigh = 'b125_formatter_high';

  SharedPreferences? _prefs;
  bool _initialized = false;

  final Set<String> _completedIds = {};
  final Set<String> _reviewIds = {};
  final Set<String> _unlockedAchievementIds = {};

  int _bonusXp = 0;
  int _streakDays = 0;
  String? _lastStudyDate;
  bool _isDarkMode = true;
  int _selectedNavIndex = 0; // 0=Dashboard, 1..8=Kapitel, 9=Arcade, 10=Spickzettel, 11=Wiederholung

  int _currentCombo = 0;
  int _bestCombo = 0;
  int _bouncerHighscore = 0;
  int _formatterHighscore = 0;

  // Für Konfetti & Toast-Feiermomente in der UI
  int _celebrationSerial = 0;
  String? _lastCelebrationMessage;

  bool get isInitialized => _initialized;
  bool get isDarkMode => _isDarkMode;
  int get selectedNavIndex => _selectedNavIndex;
  int get streakDays => _streakDays;
  int get currentCombo => _currentCombo;
  int get bestCombo => _bestCombo;
  int get bouncerHighscore => _bouncerHighscore;
  int get formatterHighscore => _formatterHighscore;
  int get celebrationSerial => _celebrationSerial;
  String? get lastCelebrationMessage => _lastCelebrationMessage;

  Set<String> get completedExerciseIds => Set.unmodifiable(_completedIds);
  Set<String> get reviewExerciseIds => Set.unmodifiable(_reviewIds);
  Set<String> get unlockedAchievementIds => Set.unmodifiable(_unlockedAchievementIds);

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
    _unlockedAchievementIds
      ..clear()
      ..addAll(_prefs?.getStringList(_keyAchievements) ?? const []);
    _bonusXp = _prefs?.getInt(_keyBonusXp) ?? 0;
    _streakDays = _prefs?.getInt(_keyStreak) ?? 0;
    _lastStudyDate = _prefs?.getString(_keyLastDate);
    _isDarkMode = _prefs?.getBool(_keyDarkMode) ?? true;
    _selectedNavIndex = _prefs?.getInt(_keySelectedNav) ?? 0;
    _bestCombo = _prefs?.getInt(_keyBestCombo) ?? 0;
    _bouncerHighscore = _prefs?.getInt(_keyBouncerHigh) ?? 0;
    _formatterHighscore = _prefs?.getInt(_keyFormatterHigh) ?? 0;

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
        _streakDays = (diff == 1) ? (_streakDays + 1) : 1;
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

  void _triggerCelebration(String message) {
    _celebrationSerial += 1;
    _lastCelebrationMessage = message;
  }

  void _unlockAchievement(String id) {
    if (_unlockedAchievementIds.add(id)) {
      _prefs?.setStringList(_keyAchievements, _unlockedAchievementIds.toList());
      final ach = ArcadeData.achievements.where((a) => a.id == id).firstOrNull;
      if (ach != null) {
        _bonusXp += 20;
        _prefs?.setInt(_keyBonusXp, _bonusXp);
        _triggerCelebration('${ach.emoji} Erfolg freigeschaltet: „${ach.title}“ (+20 Bonus-XP)!');
      }
    }
  }

  void _evaluateCurriculumAchievements({int? justSolvedDay}) {
    if (_completedIds.isNotEmpty) {
      _unlockAchievement('ach_first_step');
    }
    if (_currentCombo >= 3) {
      _unlockAchievement('ach_combo_3');
    }
    if (_currentCombo >= 6) {
      _unlockAchievement('ach_combo_6');
    }
    if (dayStatus(1) == ModuleStatus.completed) {
      _unlockAchievement('ach_kr_heir');
    }
    if (dayStatus(6) == ModuleStatus.completed) {
      _unlockAchievement('ach_pointer_tamer');
    }
    if (completedDaysCount == CurriculumData.totalDays) {
      _unlockAchievement('ach_block_125_legend');
    } else if (justSolvedDay != null && dayStatus(justSolvedDay) == ModuleStatus.completed) {
      _triggerCelebration('🎉 Kapitel $justSolvedDay komplett abgeschlossen! Starke Leistung!');
    }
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

  bool isAchievementUnlocked(String id) => _unlockedAchievementIds.contains(id);

  void markExerciseCompleted(String exerciseId, {bool solvedInReview = false}) {
    final wasAlreadyCompleted = _completedIds.contains(exerciseId);
    final added = _completedIds.add(exerciseId);
    final ex = CurriculumData.findExerciseById(exerciseId);

    if (!wasAlreadyCompleted) {
      _currentCombo += 1;
      if (_currentCombo > _bestCombo) {
        _bestCombo = _currentCombo;
        _prefs?.setInt(_keyBestCombo, _bestCombo);
      }
      if (_currentCombo >= 3) {
        _bonusXp += 10; // Combo-Serienbonus!
        _prefs?.setInt(_keyBonusXp, _bonusXp);
      }
    }

    if (solvedInReview && _reviewIds.remove(exerciseId)) {
      _bonusXp += 10;
      _prefs?.setInt(_keyBonusXp, _bonusXp);
      _prefs?.setStringList(_keyReview, _reviewIds.toList());
    }

    _recordStudyActivityToday();
    if (added) {
      _prefs?.setStringList(_keyCompleted, _completedIds.toList());
      _evaluateCurriculumAchievements(justSolvedDay: ex?.dayNumber);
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
    _currentCombo = 0; // Combo bricht bei Fehlversuch ab!
    _reviewIds.add(exerciseId);
    _prefs?.setStringList(_keyReview, _reviewIds.toList());
    notifyListeners();
  }

  void removeFromReview(String exerciseId) {
    if (_reviewIds.remove(exerciseId)) {
      _prefs?.setStringList(_keyReview, _reviewIds.toList());
      notifyListeners();
    }
  }

  void recordBouncerScore(int correctCount) {
    _recordStudyActivityToday();
    if (correctCount > _bouncerHighscore) {
      final diff = correctCount - _bouncerHighscore;
      _bouncerHighscore = correctCount;
      _bonusXp += diff * 5;
      _prefs?.setInt(_keyBouncerHigh, _bouncerHighscore);
      _prefs?.setInt(_keyBonusXp, _bonusXp);
    }
    if (correctCount >= 8) {
      _unlockAchievement('ach_snake_bouncer');
    }
    notifyListeners();
  }

  void recordFormatterScore(int points) {
    _recordStudyActivityToday();
    if (points > _formatterHighscore) {
      final diff = ((points - _formatterHighscore) / 2).round();
      _formatterHighscore = points;
      _bonusXp += diff > 0 ? diff : 5;
      _prefs?.setInt(_keyFormatterHigh, _formatterHighscore);
      _prefs?.setInt(_keyBonusXp, _bonusXp);
    }
    if (points >= 70) {
      _unlockAchievement('ach_format_sniper');
    }
    notifyListeners();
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
    ModuleStatus.inProgress => 'In Arbeit',
    ModuleStatus.completed => 'Gemeistert',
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

  int get recommendedNextDay {
    for (final day in CurriculumData.days) {
      if (dayStatus(day.dayNumber) != ModuleStatus.completed) {
        return day.dayNumber;
      }
    }
    return CurriculumData.totalDays;
  }

  LearnerRank get currentRank {
    final xp = earnedXp;
    if (xp >= 1200) {
      return const LearnerRank(
        title: 'K&R Großmeister',
        badgeEmoji: '👑',
        minXp: 1200,
        nextRankXp: null,
        nextRankTitle: null,
      );
    } else if (xp >= 800) {
      return const LearnerRank(
        title: 'Pointer-Bändiger',
        badgeEmoji: '🧭',
        minXp: 800,
        nextRankXp: 1200,
        nextRankTitle: 'K&R Großmeister',
      );
    } else if (xp >= 450) {
      return const LearnerRank(
        title: 'Speicher-Architekt',
        badgeEmoji: '🧠',
        minXp: 450,
        nextRankXp: 800,
        nextRankTitle: 'Pointer-Bändiger',
      );
    } else if (xp >= 160) {
      return const LearnerRank(
        title: 'Syntax-Jäger',
        badgeEmoji: '⚡',
        minXp: 160,
        nextRankXp: 450,
        nextRankTitle: 'Speicher-Architekt',
      );
    } else {
      return const LearnerRank(
        title: 'C-Starter',
        badgeEmoji: '🌱',
        minXp: 0,
        nextRankXp: 160,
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
    _currentCombo = 0;
    await _prefs?.setStringList(_keyCompleted, _completedIds.toList());
    await _prefs?.setStringList(_keyReview, _reviewIds.toList());
    notifyListeners();
  }

  Future<void> resetAllProgress() async {
    _completedIds.clear();
    _reviewIds.clear();
    _unlockedAchievementIds.clear();
    _bonusXp = 0;
    _streakDays = 0;
    _lastStudyDate = null;
    _currentCombo = 0;
    _bestCombo = 0;
    _bouncerHighscore = 0;
    _formatterHighscore = 0;
    await _prefs?.remove(_keyCompleted);
    await _prefs?.remove(_keyReview);
    await _prefs?.remove(_keyAchievements);
    await _prefs?.remove(_keyBonusXp);
    await _prefs?.remove(_keyStreak);
    await _prefs?.remove(_keyLastDate);
    await _prefs?.remove(_keyBestCombo);
    await _prefs?.remove(_keyBouncerHigh);
    await _prefs?.remove(_keyFormatterHigh);
    notifyListeners();
  }
}
