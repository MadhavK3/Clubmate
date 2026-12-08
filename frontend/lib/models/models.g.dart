// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      role: json['role'] as String,
      skills:
          (json['skills'] as List<dynamic>).map((e) => e as String).toList(),
      profileImageUrl: json['profile_image_url'] as String?,
      socialLinks: (json['social_links'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'name': instance.name,
      'role': instance.role,
      'skills': instance.skills,
      'profile_image_url': instance.profileImageUrl,
      'social_links': instance.socialLinks,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

Club _$ClubFromJson(Map<String, dynamic> json) => Club(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      createdBy: json['created_by'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$ClubToJson(Club instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'created_by': instance.createdBy,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

ClubMember _$ClubMemberFromJson(Map<String, dynamic> json) => ClubMember(
      userId: json['userId'] as String,
      clubId: json['clubId'] as String,
      role: json['role'] as String,
      joinedAt: DateTime.parse(json['joined_at'] as String),
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ClubMemberToJson(ClubMember instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'clubId': instance.clubId,
      'role': instance.role,
      'joined_at': instance.joinedAt.toIso8601String(),
      'user': instance.user,
    };

Task _$TaskFromJson(Map<String, dynamic> json) => Task(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      status: json['status'] as String,
      priority: json['priority'] as String,
      clubId: json['club_id'] as String,
      createdBy: json['created_by'] as String,
      assignedTo: json['assigned_to'] as String?,
      dueDate: json['due_date'] == null
          ? null
          : DateTime.parse(json['due_date'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$TaskToJson(Task instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'status': instance.status,
      'priority': instance.priority,
      'club_id': instance.clubId,
      'created_by': instance.createdBy,
      'assigned_to': instance.assignedTo,
      'due_date': instance.dueDate?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

Event _$EventFromJson(Map<String, dynamic> json) => Event(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      date: DateTime.parse(json['date'] as String),
      time: json['time'] as String,
      location: json['location'] as String,
      category: json['category'] as String,
      status: json['status'] as String,
      attendees: (json['attendees'] as num).toInt(),
      maxAttendees: (json['max_attendees'] as num).toInt(),
      clubId: json['club_id'] as String,
      createdBy: json['created_by'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$EventToJson(Event instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'date': instance.date.toIso8601String(),
      'time': instance.time,
      'location': instance.location,
      'category': instance.category,
      'status': instance.status,
      'attendees': instance.attendees,
      'max_attendees': instance.maxAttendees,
      'club_id': instance.clubId,
      'created_by': instance.createdBy,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

FinanceRecord _$FinanceRecordFromJson(Map<String, dynamic> json) =>
    FinanceRecord(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      amount: (json['amount'] as num).toDouble(),
      type: json['type'] as String,
      category: json['category'] as String,
      clubId: json['club_id'] as String,
      createdBy: json['created_by'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$FinanceRecordToJson(FinanceRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'amount': instance.amount,
      'type': instance.type,
      'category': instance.category,
      'club_id': instance.clubId,
      'created_by': instance.createdBy,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

AlumniMentor _$AlumniMentorFromJson(Map<String, dynamic> json) => AlumniMentor(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      company: json['company'] as String?,
      position: json['position'] as String?,
      skills:
          (json['skills'] as List<dynamic>).map((e) => e as String).toList(),
      bio: json['bio'] as String?,
      linkedin: json['linkedin'] as String?,
      graduationYear: (json['graduation_year'] as num?)?.toInt(),
      isAvailable: json['is_available'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$AlumniMentorToJson(AlumniMentor instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'company': instance.company,
      'position': instance.position,
      'skills': instance.skills,
      'bio': instance.bio,
      'linkedin': instance.linkedin,
      'graduation_year': instance.graduationYear,
      'is_available': instance.isAvailable,
      'created_at': instance.createdAt.toIso8601String(),
    };

AlumniConnectionRequest _$AlumniConnectionRequestFromJson(
        Map<String, dynamic> json) =>
    AlumniConnectionRequest(
      id: json['id'] as String,
      mentorId: json['mentor_id'] as String,
      studentId: json['student_id'] as String,
      message: json['message'] as String,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$AlumniConnectionRequestToJson(
        AlumniConnectionRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'mentor_id': instance.mentorId,
      'student_id': instance.studentId,
      'message': instance.message,
      'status': instance.status,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

AnalyticsData _$AnalyticsDataFromJson(Map<String, dynamic> json) =>
    AnalyticsData(
      completionRate: (json['completion_rate'] as num).toDouble(),
      participationRate: (json['participation_rate'] as num).toDouble(),
      skillDistribution:
          Map<String, int>.from(json['skill_distribution'] as Map),
      activeMembers: (json['active_members'] as num).toInt(),
      totalTasks: (json['total_tasks'] as num).toInt(),
    );

Map<String, dynamic> _$AnalyticsDataToJson(AnalyticsData instance) =>
    <String, dynamic>{
      'completion_rate': instance.completionRate,
      'participation_rate': instance.participationRate,
      'skill_distribution': instance.skillDistribution,
      'active_members': instance.activeMembers,
      'total_tasks': instance.totalTasks,
    };

AIRecommendation _$AIRecommendationFromJson(Map<String, dynamic> json) =>
    AIRecommendation(
      title: json['title'] as String,
      description: json['description'] as String,
      skillsRequired: (json['skills_required'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      estimatedDuration: json['estimated_duration'] as String,
    );

Map<String, dynamic> _$AIRecommendationToJson(AIRecommendation instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'skills_required': instance.skillsRequired,
      'estimated_duration': instance.estimatedDuration,
    };

AuthResponse _$AuthResponseFromJson(Map<String, dynamic> json) => AuthResponse(
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      session: json['session'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$AuthResponseToJson(AuthResponse instance) =>
    <String, dynamic>{
      'user': instance.user,
      'session': instance.session,
    };