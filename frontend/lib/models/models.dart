import 'package:json_annotation/json_annotation.dart';

part 'models.g.dart';

@JsonSerializable()
class User {
  final String id;
  final String email;
  final String name;
  final String role;
  final List<String> skills;
  @JsonKey(name: 'profile_image_url')
  final String? profileImageUrl;
  @JsonKey(name: 'social_links')
  final Map<String, String>? socialLinks;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    required this.skills,
    this.profileImageUrl,
    this.socialLinks,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? role,
    List<String>? skills,
    String? profileImageUrl,
    Map<String, String>? socialLinks,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      role: role ?? this.role,
      skills: skills ?? this.skills,
      profileImageUrl: profileImageUrl,
      socialLinks: socialLinks ?? this.socialLinks,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

@JsonSerializable()
class Club {
  final String id;
  final String name;
  final String? description;
  @JsonKey(name: 'created_by')
  final String createdBy;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  Club({
    required this.id,
    required this.name,
    this.description,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Club.fromJson(Map<String, dynamic> json) => _$ClubFromJson(json);
  Map<String, dynamic> toJson() => _$ClubToJson(this);
}

@JsonSerializable()
class ClubMember {
  final String userId;
  final String clubId;
  final String role;
  @JsonKey(name: 'joined_at')
  final DateTime joinedAt;
  final User? user;

  ClubMember({
    required this.userId,
    required this.clubId,
    required this.role,
    required this.joinedAt,
    this.user,
  });

  factory ClubMember.fromJson(Map<String, dynamic> json) =>
      _$ClubMemberFromJson(json);
  Map<String, dynamic> toJson() => _$ClubMemberToJson(this);
}

@JsonSerializable()
class Task {
  final String id;
  final String title;
  final String? description;
  final String status;
  final String priority;
  @JsonKey(name: 'club_id')
  final String clubId;
  @JsonKey(name: 'created_by')
  final String createdBy;
  @JsonKey(name: 'assigned_to')
  final String? assignedTo;
  @JsonKey(name: 'due_date')
  final DateTime? dueDate;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  Task({
    required this.id,
    required this.title,
    this.description,
    required this.status,
    required this.priority,
    required this.clubId,
    required this.createdBy,
    this.assignedTo,
    this.dueDate,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);
  Map<String, dynamic> toJson() => _$TaskToJson(this);
}

@JsonSerializable()
class Event {
  final String id;
  final String title;
  final String? description;
  final DateTime date;
  final String time;
  final String location;
  final String category;
  final String status;
  final int attendees;
  @JsonKey(name: 'max_attendees')
  final int maxAttendees;
  @JsonKey(name: 'club_id')
  final String clubId;
  @JsonKey(name: 'created_by')
  final String createdBy;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  Event({
    required this.id,
    required this.title,
    this.description,
    required this.date,
    required this.time,
    required this.location,
    required this.category,
    required this.status,
    required this.attendees,
    required this.maxAttendees,
    required this.clubId,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);
  Map<String, dynamic> toJson() => _$EventToJson(this);
}

@JsonSerializable()
class FinanceRecord {
  final String id;
  final String title;
  final String? description;
  final double amount;
  final String type; // 'income' or 'expense'
  final String category;
  @JsonKey(name: 'club_id')
  final String clubId;
  @JsonKey(name: 'created_by')
  final String createdBy;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  FinanceRecord({
    required this.id,
    required this.title,
    this.description,
    required this.amount,
    required this.type,
    required this.category,
    required this.clubId,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });

  factory FinanceRecord.fromJson(Map<String, dynamic> json) =>
      _$FinanceRecordFromJson(json);
  Map<String, dynamic> toJson() => _$FinanceRecordToJson(this);
}

@JsonSerializable()
class AlumniMentor {
  final String id;
  final String name;
  final String email;
  final String? company;
  final String? position;
  final List<String> skills;
  final String? bio;
  final String? linkedin;
  @JsonKey(name: 'graduation_year')
  final int? graduationYear;
  @JsonKey(name: 'is_available')
  final bool isAvailable;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  AlumniMentor({
    required this.id,
    required this.name,
    required this.email,
    this.company,
    this.position,
    required this.skills,
    this.bio,
    this.linkedin,
    this.graduationYear,
    required this.isAvailable,
    required this.createdAt,
  });

  factory AlumniMentor.fromJson(Map<String, dynamic> json) =>
      _$AlumniMentorFromJson(json);
  Map<String, dynamic> toJson() => _$AlumniMentorToJson(this);
}

@JsonSerializable()
class AlumniConnectionRequest {
  final String id;
  @JsonKey(name: 'mentor_id')
  final String mentorId;
  @JsonKey(name: 'student_id')
  final String studentId;
  final String message;
  final String status; // 'pending', 'accepted', 'rejected'
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  AlumniConnectionRequest({
    required this.id,
    required this.mentorId,
    required this.studentId,
    required this.message,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AlumniConnectionRequest.fromJson(Map<String, dynamic> json) =>
      _$AlumniConnectionRequestFromJson(json);
  Map<String, dynamic> toJson() => _$AlumniConnectionRequestToJson(this);
}

@JsonSerializable()
class AnalyticsData {
  @JsonKey(name: 'completion_rate')
  final double completionRate;
  @JsonKey(name: 'participation_rate')
  final double participationRate;
  @JsonKey(name: 'skill_distribution')
  final Map<String, int> skillDistribution;
  @JsonKey(name: 'active_members')
  final int activeMembers;
  @JsonKey(name: 'total_tasks')
  final int totalTasks;

  AnalyticsData({
    required this.completionRate,
    required this.participationRate,
    required this.skillDistribution,
    required this.activeMembers,
    required this.totalTasks,
  });

  factory AnalyticsData.fromJson(Map<String, dynamic> json) =>
      _$AnalyticsDataFromJson(json);
  Map<String, dynamic> toJson() => _$AnalyticsDataToJson(this);
}

@JsonSerializable()
class AIRecommendation {
  final String title;
  final String description;
  @JsonKey(name: 'skills_required')
  final List<String> skillsRequired;
  @JsonKey(name: 'estimated_duration')
  final String estimatedDuration;

  AIRecommendation({
    required this.title,
    required this.description,
    required this.skillsRequired,
    required this.estimatedDuration,
  });

  factory AIRecommendation.fromJson(Map<String, dynamic> json) =>
      _$AIRecommendationFromJson(json);
  Map<String, dynamic> toJson() => _$AIRecommendationToJson(this);
}

@JsonSerializable()
class AuthResponse {
  final User user;
  final Map<String, dynamic> session;

  AuthResponse({
    required this.user,
    required this.session,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);
  Map<String, dynamic> toJson() => _$AuthResponseToJson(this);
}