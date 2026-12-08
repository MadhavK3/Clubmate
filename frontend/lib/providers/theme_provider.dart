import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Theme Mode Provider
final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  return ThemeModeNotifier();
});

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier() : super(ThemeMode.system) {
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool('isDarkMode') ?? false;
    state = isDark ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final newMode = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    await prefs.setBool('isDarkMode', newMode == ThemeMode.dark);
    state = newMode;
  }

  void setThemeMode(ThemeMode mode) {
    state = mode;
  }
}

// User Provider
final userProvider = StateProvider<User?>((ref) => null);

class User {
  final String id;
  final String name;
  final String email;
  final String role;
  final String avatarUrl;
  final int xp;
  final List<String> badges;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.avatarUrl,
    required this.xp,
    required this.badges,
  });
}

// Club Provider
final clubProvider = StateProvider<Club?>((ref) => null);

class Club {
  final String id;
  final String name;
  final String description;
  final String logoUrl;
  final List<String> members;
  final String presidentId;
  final Map<String, dynamic> settings;

  Club({
    required this.id,
    required this.name,
    required this.description,
    required this.logoUrl,
    required this.members,
    required this.presidentId,
    required this.settings,
  });
}
