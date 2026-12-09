import 'package:flutter/material.dart';

class AppConstants {
  // App Information
  static const String appName = "Smart Club Hub";
  static const String appVersion = "1.0.0";
  static const String appDescription = "AI-powered club management platform";
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  
  // Border Radius
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 20.0;
  
  // Icon Sizes
  static const double iconS = 16.0;
  static const double iconM = 20.0;
  static const double iconL = 24.0;
  static const double iconXL = 32.0;
  
  // Font Sizes
  static const double fontSizeXS = 10.0;
  static const double fontSizeS = 12.0;
  static const double fontSizeM = 14.0;
  static const double fontSizeL = 16.0;
  static const double fontSizeXL = 18.0;
  static const double fontSizeXXL = 24.0;
  
  // API Endpoints
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8000',
  );
  static const String authEndpoint = "/auth";
  static const String usersEndpoint = "/users";
  static const String clubsEndpoint = "/clubs";
  static const String tasksEndpoint = "/tasks";
  static const String eventsEndpoint = "/events";
  static const String membersEndpoint = "/members";
  static const String financeEndpoint = "/finance";
  static const String alumniEndpoint = "/alumni";
  static const String analyticsEndpoint = "/analytics";
  static const String aiEndpoint = "/ai";
  static const String mediaEndpoint = "/media"; // <<-- ADDED
  
  // Storage Keys
  static const String userTokenKey = "user_token";
  static const String userDataKey = "user_data";
  static const String themeModeKey = "theme_mode";
  static const String onboardingKey = "onboarding_completed";
  
  // Default Values
  static const int defaultPageSize = 20;
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const int maxVideoSize = 50 * 1024 * 1024; // 50MB
  
  // Feature Flags
  static const bool enableAI = true;
  static const bool enableGamification = true;
  static const bool enableAnalytics = true;
  static const bool enablePushNotifications = false;
  
  // Mock Data
  static const List<String> clubCategories = [
    "Technology",
    "Design",
    "Business",
    "Arts",
    "Sports",
    "Music",
    "Science",
    "Literature",
    "Photography",
    "Dance",
  ];
  
  static const List<String> eventTypes = [
    "Workshop",
    "Competition",
    "Meeting",
    "Networking",
    "Conference",
    "Social",
    "Educational",
    "Cultural",
    "Sports",
    "Fundraising",
  ];
  
  static const List<String> skillCategories = [
    "Programming",
    "Design",
    "Marketing",
    "Leadership",
    "Communication",
    "Project Management",
    "Data Analysis",
    "Writing",
    "Public Speaking",
    "Research",
  ];
}

class AppStrings {
  // Common
  static const String loading = "Loading...";
  static const String error = "Something went wrong";
  static const String success = "Success!";
  static const String cancel = "Cancel";
  static const String save = "Save";
  static const String edit = "Edit";
  static const String delete = "Delete";
  static const String confirm = "Confirm";
  static const String retry = "Retry";
  
  // Authentication
  static const String login = "Sign In";
  static const String signup = "Sign Up";
  static const String logout = "Sign Out";
  static const String forgotPassword = "Forgot Password?";
  static const String email = "Email";
  static const String password = "Password";
  static const String confirmPassword = "Confirm Password";
  
  // Navigation
  static const String home = "Home";
  static const String projects = "Projects";
  static const String events = "Events";
  static const String members = "Members";
  static const String finances = "Finances";
  static const String analytics = "Analytics";
  static const String settings = "Settings";
  
  // Features
  static const String aiAssistant = "AI Assistant";
  static const String community = "Community";
  static const String skills = "Skills";
  static const String engagement = "Engagement";
  static const String notifications = "Notifications";
  
  // Actions
  static const String add = "Add";
  static const String create = "Create";
  static const String join = "Join";
  static const String leave = "Leave";
  static const String invite = "Invite";
  static const String share = "Share";
  static const String connect = "Connect";
  static const String view = "View";
  static const String download = "Download";
  static const String upload = "Upload";
}

class AppIcons {
  // Navigation
  static const IconData home = Icons.home_rounded;
  static const IconData projects = Icons.folder_copy_rounded;
  static const IconData events = Icons.event_rounded;
  static const IconData members = Icons.people_rounded;
  static const IconData finances = Icons.account_balance_wallet_rounded;
  
  // Actions
  static const IconData add = Icons.add_rounded;
  static const IconData edit = Icons.edit_rounded;
  static const IconData delete = Icons.delete_rounded;
  static const IconData save = Icons.save_rounded;
  static const IconData search = Icons.search_rounded;
  static const IconData filter = Icons.filter_list_rounded;
  static const IconData sort = Icons.sort_rounded;
  
  // Features
  static const IconData ai = Icons.psychology_rounded;
  static const IconData analytics = Icons.analytics_rounded;
  static const IconData community = Icons.people_alt_rounded;
  static const IconData skills = Icons.school_rounded;
  static const IconData engagement = Icons.emoji_events_rounded;
  
  // Status
  static const IconData success = Icons.check_circle_rounded;
  static const IconData error = Icons.error_rounded;
  static const IconData warning = Icons.warning_rounded;
  static const IconData info = Icons.info_rounded;
  
  // Social
  static const IconData like = Icons.favorite_rounded;
  static const IconData comment = Icons.chat_bubble_rounded;
  static const IconData share = Icons.share_rounded;
  static const IconData follow = Icons.person_add_rounded;
}