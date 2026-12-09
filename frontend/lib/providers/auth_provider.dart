import 'dart:convert';
import 'dart:io'; 
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_club_hub/models/models.dart';
import 'package:smart_club_hub/services/api_service.dart';
import 'package:smart_club_hub/utils/constants.dart';

// API Service Provider
final apiServiceProvider = Provider<ApiService>((ref) {
  final apiService = ApiService();
  apiService.initialize();
  return apiService;
});

// Authentication State
class AuthState {
  final bool isLoading;
  final bool isAuthenticated;
  final User? user;
  final String? error;

  AuthState({
    this.isLoading = false,
    this.isAuthenticated = false,
    this.user,
    this.error,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isAuthenticated,
    User? user,
    String? error,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      error: error,
    );
  }
}

// Authentication Notifier
class AuthNotifier extends StateNotifier<AuthState> {
  final ApiService _apiService;

  AuthNotifier(this._apiService) : super(AuthState()) {
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    state = state.copyWith(isLoading: true);
    
    try {
      final isAuthenticated = await _apiService.isAuthenticated();
      if (isAuthenticated) {
        final userData = await _apiService.getCurrentUser();
        if (userData != null) {
          final user = User.fromJson(userData);
          state = state.copyWith(
            isLoading: false,
            isAuthenticated: true,
            user: user,
          );
        } else {
          state = state.copyWith(isLoading: false, isAuthenticated: false);
        }
      } else {
        state = state.copyWith(isLoading: false, isAuthenticated: false);
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: false,
        error: e.toString(),
      );
    }
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final response = await _apiService.login(email, password);
      final user = User.fromJson(response['user']);
      
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        user: user,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      return false;
    }
  }

  Future<bool> signup({
    required String email,
    required String password,
    required String name,
    required String role,
    List<String> skills = const [],
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final response = await _apiService.signup(
        email: email,
        password: password,
        name: name,
        role: role,
        skills: skills,
      );
      final user = User.fromJson(response['user']);
      
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        user: user,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      return false;
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true);
    
    try {
      await _apiService.logout();
      state = AuthState();
    } catch (e) {
      // Even if logout fails on server, clear local state
      state = AuthState();
    }
  }

  Future<bool> updateProfile({
    required String name,
    required String role,
    required List<String> skills,
    Map<String, String>? socialLinks,
  }) async {
    if (state.user == null) {
      state = state.copyWith(isLoading: false, error: "User not authenticated.");
      return false;
    }

    state = state.copyWith(isLoading: true, error: null);
    try {
      try {
        await _apiService.updateUserSkills(skills);
      } catch (_) {
        // Continue with local persistence if backend skills endpoint is unavailable
      }

      final updatedUser = state.user!.copyWith(
        name: name,
        role: role,
        skills: skills,
        profileImageUrl: state.user!.profileImageUrl,
        socialLinks: socialLinks,
        updatedAt: DateTime.now(),
      );

      await _apiService.storage.write(
        key: AppConstants.userDataKey,
        value: jsonEncode(updatedUser.toJson()),
      );

      state = state.copyWith(isLoading: false, user: updatedUser);
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: "Failed to update profile: ${e.toString()}",
      );
      return false;
    }
  }

  Future<void> refreshUser() async {
    try {
      final userData = await _apiService.getUserProfile();
      final user = User.fromJson(userData);
      
      // Update local storage to persist the most recent user data including image URL
      await _apiService.storage.write(key: AppConstants.userDataKey, value: jsonEncode(userData)); 

      state = state.copyWith(user: user);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  // --- NEW METHOD: Update Profile Image ---
  Future<bool> updateProfileImage(File file) async {
    state = state.copyWith(isLoading: true, error: null);
    if (state.user == null) {
      state = state.copyWith(isLoading: false, error: "User not authenticated.");
      return false;
    }
    
    try {
      final response = await _apiService.uploadProfileImage(file);
      final newUrl = response['public_url'];
      
      // Create a new User instance with the updated profile URL
      final updatedUser = state.user!.copyWith(profileImageUrl: newUrl);
      
      // Update local storage and state
      await _apiService.storage.write(
        key: AppConstants.userDataKey,
        value: jsonEncode(updatedUser.toJson()),
      );
      state = state.copyWith(
        isLoading: false,
        user: updatedUser,
      );
      
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }
  
  // --- NEW METHOD: Delete Profile Image ---
  Future<bool> deleteProfileImage() async {
    state = state.copyWith(isLoading: true, error: null);
    if (state.user == null) {
      state = state.copyWith(isLoading: false, error: "User not authenticated.");
      return false;
    }
    
    try {
      await _apiService.deleteProfileImage();
      
      // Create a new User instance with the cleared profile URL (pass null)
      final updatedUser = state.user!.copyWith(profileImageUrl: null);
      
      // Update local storage and state
      await _apiService.storage.write(
        key: AppConstants.userDataKey,
        value: jsonEncode(updatedUser.toJson()),
      );
      state = state.copyWith(
        isLoading: false,
        user: updatedUser,
      );
      
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }
}

// Authentication Provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return AuthNotifier(apiService);
});

// Convenience Providers
final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authProvider).user;
});

final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).isAuthenticated;
});

final authLoadingProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).isLoading;
});

final authErrorProvider = Provider<String?>((ref) {
  return ref.watch(authProvider).error;
});