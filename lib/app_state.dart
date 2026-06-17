import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models.dart';

class AppState extends ChangeNotifier {
  AppState(this._prefs);

  static const _storageKey = 'scoottrack_state_v1';
  final SharedPreferences _prefs;

  bool onboardingComplete = false;
  Set<String> visitedPlaces = {};
  Set<String> masteredTricks = {};
  Set<String> completedTraining = {};
  List<RideSession> sessions = [];
  List<GearItem> gear = [];
  int activeDays = 0;
  DateTime? lastActivityDate;

  static Future<AppState> load() async {
    final prefs = await SharedPreferences.getInstance();
    final state = AppState(prefs);
    final raw = prefs.getString(_storageKey);
    if (raw != null) {
      state._restore(jsonDecode(raw) as Map<String, dynamic>);
    }
    return state;
  }

  void _restore(Map<String, dynamic> json) {
    onboardingComplete = json['onboardingComplete'] as bool? ?? false;
    visitedPlaces = Set<String>.from(json['visitedPlaces'] as List? ?? []);
    masteredTricks = Set<String>.from(json['masteredTricks'] as List? ?? []);
    completedTraining = Set<String>.from(
      json['completedTraining'] as List? ?? [],
    );
    sessions = (json['sessions'] as List? ?? [])
        .map((item) => RideSession.fromJson(item as Map<String, dynamic>))
        .toList();
    gear = (json['gear'] as List? ?? [])
        .map((item) => GearItem.fromJson(item as Map<String, dynamic>))
        .toList();
    activeDays = json['activeDays'] as int? ?? 0;
    final last = json['lastActivityDate'] as String?;
    lastActivityDate = last == null ? null : DateTime.parse(last);
  }

  Future<void> _save() async {
    await _prefs.setString(
      _storageKey,
      jsonEncode({
        'onboardingComplete': onboardingComplete,
        'visitedPlaces': visitedPlaces.toList(),
        'masteredTricks': masteredTricks.toList(),
        'completedTraining': completedTraining.toList(),
        'sessions': sessions.map((item) => item.toJson()).toList(),
        'gear': gear.map((item) => item.toJson()).toList(),
        'activeDays': activeDays,
        'lastActivityDate': lastActivityDate?.toIso8601String(),
      }),
    );
  }

  void finishOnboarding() {
    onboardingComplete = true;
    notifyListeners();
    _save();
  }

  void toggleVisited(String id) {
    visitedPlaces.contains(id)
        ? visitedPlaces.remove(id)
        : visitedPlaces.add(id);
    _touchActivity();
    notifyListeners();
    _save();
  }

  bool canMaster(Trick trick) =>
      trick.prerequisites.every(masteredTricks.contains);
  void toggleMastered(Trick trick) {
    if (!masteredTricks.contains(trick.id) && !canMaster(trick)) return;
    masteredTricks.contains(trick.id)
        ? masteredTricks.remove(trick.id)
        : masteredTricks.add(trick.id);
    _touchActivity();
    notifyListeners();
    _save();
  }

  void toggleTraining(String id) {
    completedTraining.contains(id)
        ? completedTraining.remove(id)
        : completedTraining.add(id);
    _touchActivity();
    notifyListeners();
    _save();
  }

  void addSession(RideSession session) {
    sessions.insert(0, session);
    _touchActivity();
    notifyListeners();
    _save();
  }

  void deleteSession(String id) {
    sessions.removeWhere((item) => item.id == id);
    notifyListeners();
    _save();
  }

  void addGear(GearItem item) {
    gear.add(item);
    notifyListeners();
    _save();
  }

  void removeGear(String id) {
    gear.removeWhere((item) => item.id == id);
    notifyListeners();
    _save();
  }

  void serviceGear(String id) {
    final index = gear.indexWhere((item) => item.id == id);
    if (index < 0) return;
    final old = gear[index];
    gear[index] = GearItem(
      id: old.id,
      name: old.name,
      category: old.category,
      installedAt: DateTime.now(),
      serviceIntervalDays: old.serviceIntervalDays,
      notes: old.notes,
    );
    _touchActivity();
    notifyListeners();
    _save();
  }

  int get totalSeconds =>
      sessions.fold(0, (total, item) => total + item.durationSeconds);
  double get totalDistance =>
      sessions.fold(0, (total, item) => total + item.distanceKm);

  void _touchActivity() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    if (lastActivityDate == null) {
      activeDays = 1;
    } else {
      final last = DateTime(
        lastActivityDate!.year,
        lastActivityDate!.month,
        lastActivityDate!.day,
      );
      final gap = today.difference(last).inDays;
      if (gap == 1) activeDays += 1;
      if (gap > 1) activeDays = 1;
    }
    lastActivityDate = now;
  }

  Future<void> reset() async {
    onboardingComplete = false;
    visitedPlaces.clear();
    masteredTricks.clear();
    completedTraining.clear();
    sessions.clear();
    gear.clear();
    activeDays = 0;
    lastActivityDate = null;
    await _prefs.remove(_storageKey);
    notifyListeners();
  }
}
