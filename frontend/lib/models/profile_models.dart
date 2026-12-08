// Profile models for backend integration

class Member {
  final String id;
  final String name;
  final String department;
  final String year;
  final String role;
  final List<String> skills;
  final List<String> aiSuggestedTasks;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String email;
  final String phone;
  final String profileImageUrl;
  final Map<String, dynamic> preferences;

  Member({
    required this.id,
    required this.name,
    required this.department,
    required this.year,
    required this.role,
    required this.skills,
    required this.aiSuggestedTasks,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.email,
    required this.phone,
    this.profileImageUrl = '',
    this.preferences = const {},
  });

  factory Member.fromJson(Map<String, dynamic> json) {
    return Member(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      department: json['department'] ?? '',
      year: json['year'] ?? '',
      role: json['role'] ?? '',
      skills: List<String>.from(json['skills'] ?? []),
      aiSuggestedTasks: List<String>.from(json['ai_suggested_tasks'] ?? json['aiSuggestedTasks'] ?? []),
      status: json['status'] ?? 'Active',
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
      updatedAt: json['updated_at'] != null 
          ? DateTime.parse(json['updated_at']) 
          : DateTime.now(),
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      profileImageUrl: json['profile_image_url'] ?? json['profileImageUrl'] ?? '',
      preferences: Map<String, dynamic>.from(json['preferences'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'department': department,
      'year': year,
      'role': role,
      'skills': skills,
      'ai_suggested_tasks': aiSuggestedTasks,
      'status': status,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'email': email,
      'phone': phone,
      'profile_image_url': profileImageUrl,
      'preferences': preferences,
    };
  }

  Member copyWith({
    String? id,
    String? name,
    String? department,
    String? year,
    String? role,
    List<String>? skills,
    List<String>? aiSuggestedTasks,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? email,
    String? phone,
    String? profileImageUrl,
    Map<String, dynamic>? preferences,
  }) {
    return Member(
      id: id ?? this.id,
      name: name ?? this.name,
      department: department ?? this.department,
      year: year ?? this.year,
      role: role ?? this.role,
      skills: skills ?? this.skills,
      aiSuggestedTasks: aiSuggestedTasks ?? this.aiSuggestedTasks,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      preferences: preferences ?? this.preferences,
    );
  }
}

class Task {
  final String id;
  final String taskTitle;
  final String description;
  final String assignedTo;
  final String assignedBy;
  final String status;
  final DateTime deadline;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String priority;
  final List<String> requiredSkills;
  final String category;
  final Map<String, dynamic> metadata;

  // Getter for title (alias for taskTitle)
  String get title => taskTitle;
  
  // Getter for dueDate (alias for deadline)
  DateTime? get dueDate => deadline;

  Task({
    required this.id,
    required this.taskTitle,
    required this.description,
    required this.assignedTo,
    required this.assignedBy,
    required this.status,
    required this.deadline,
    required this.createdAt,
    required this.updatedAt,
    required this.priority,
    required this.requiredSkills,
    required this.category,
    this.metadata = const {},
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id']?.toString() ?? '',
      taskTitle: json['title'] ?? json['taskTitle'] ?? '',
      description: json['description'] ?? '',
      assignedTo: json['assigned_to'] ?? json['assignedTo'] ?? '',
      assignedBy: json['assigned_by'] ?? json['assignedBy'] ?? '',
      status: json['status'] ?? 'Pending',
      deadline: json['due_date'] != null 
          ? DateTime.parse(json['due_date']) 
          : DateTime.now(),
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
      updatedAt: json['updated_at'] != null 
          ? DateTime.parse(json['updated_at']) 
          : DateTime.now(),
      priority: json['priority'] ?? 'Medium',
      requiredSkills: List<String>.from(json['required_skills'] ?? json['requiredSkills'] ?? []),
      category: json['category'] ?? '',
      metadata: Map<String, dynamic>.from(json['metadata'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': taskTitle,
      'description': description,
      'assigned_to': assignedTo,
      'assigned_by': assignedBy,
      'status': status,
      'due_date': deadline.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'priority': priority,
      'required_skills': requiredSkills,
      'category': category,
      'metadata': metadata,
    };
  }

  Task copyWith({
    String? id,
    String? taskTitle,
    String? description,
    String? assignedTo,
    String? assignedBy,
    String? status,
    DateTime? deadline,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? priority,
    List<String>? requiredSkills,
    String? category,
    Map<String, dynamic>? metadata,
  }) {
    return Task(
      id: id ?? this.id,
      taskTitle: taskTitle ?? this.taskTitle,
      description: description ?? this.description,
      assignedTo: assignedTo ?? this.assignedTo,
      assignedBy: assignedBy ?? this.assignedBy,
      status: status ?? this.status,
      deadline: deadline ?? this.deadline,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      priority: priority ?? this.priority,
      requiredSkills: requiredSkills ?? this.requiredSkills,
      category: category ?? this.category,
      metadata: metadata ?? this.metadata,
    );
  }
}

class SkillAnalytics {
  final String skill;
  final int count;
  final double percentage;
  final List<String> members;

  SkillAnalytics({
    required this.skill,
    required this.count,
    required this.percentage,
    required this.members,
  });
}

class TaskAssignment {
  final String memberId;
  final String memberName;
  final List<String> skills;
  final List<String> suggestedTasks;
  final String status;

  TaskAssignment({
    required this.memberId,
    required this.memberName,
    required this.skills,
    required this.suggestedTasks,
    required this.status,
  });
}
