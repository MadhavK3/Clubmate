import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/profile_models.dart';

class AITaskAllocator {
  static const String _openaiApiKey = 'YOUR_OPENAI_API_KEY'; // Replace with your actual API key
  static const String _openaiBaseUrl = 'https://api.openai.com/v1/chat/completions';
  
  // Skill to task mapping for local recommendations
  static const Map<String, List<String>> _taskMapping = {
    "Flutter": [
      "App Module Development",
      "Frontend Integration",
      "UI Component Design",
      "Mobile App Testing"
    ],
    "UI/UX": [
      "User Interface Design",
      "User Experience Research",
      "Prototype Creation",
      "Design System Development"
    ],
    "Finance": [
      "Budget Planning",
      "Expense Analytics",
      "Financial Reporting",
      "Cost Management"
    ],
    "Public Speaking": [
      "Anchoring Events",
      "Pitch Presentations",
      "Workshop Facilitation",
      "Public Relations"
    ],
    "Marketing": [
      "Promotion Strategy",
      "Social Media Outreach",
      "Content Creation",
      "Brand Management"
    ],
    "AI/ML": [
      "Data Model Training",
      "AI Chatbot Module",
      "Machine Learning Research",
      "Data Analysis"
    ],
    "Content Writing": [
      "Blog Post Creation",
      "Technical Documentation",
      "Social Media Content",
      "Newsletter Writing"
    ],
    "Video Editing": [
      "Event Video Production",
      "Promotional Videos",
      "Tutorial Creation",
      "Content Editing"
    ],
    "Event Management": [
      "Event Planning",
      "Venue Coordination",
      "Logistics Management",
      "Event Execution"
    ],
    "Web Development": [
      "Website Development",
      "Backend Integration",
      "Database Management",
      "API Development"
    ],
    "Graphic Design": [
      "Poster Design",
      "Logo Creation",
      "Brand Identity",
      "Visual Content"
    ],
    "Photography": [
      "Event Photography",
      "Portrait Sessions",
      "Documentation",
      "Visual Storytelling"
    ],
    "Networking": [
      "Industry Connections",
      "Partnership Development",
      "Community Building",
      "Relationship Management"
    ],
    "Leadership": [
      "Team Management",
      "Project Coordination",
      "Strategic Planning",
      "Mentorship"
    ],
    "Research": [
      "Market Research",
      "Technology Trends",
      "Competitive Analysis",
      "Academic Research"
    ],
  };

  /// Generate AI-powered task suggestions using OpenAI API
  static Future<List<String>> generateAITaskSuggestions({
    required String name,
    required List<String> skills,
    required String department,
    required String role,
  }) async {
    try {
      // First try OpenAI API
      final aiSuggestions = await _getOpenAISuggestions(
        name: name,
        skills: skills,
        department: department,
        role: role,
      );
      
      if (aiSuggestions.isNotEmpty) {
        return aiSuggestions;
      }
    } catch (e) {
      print('OpenAI API error: $e');
    }

    // Fallback to local mapping
    return _getLocalSuggestions(skills);
  }

  /// Get suggestions from OpenAI API
  static Future<List<String>> _getOpenAISuggestions({
    required String name,
    required List<String> skills,
    required String department,
    required String role,
  }) async {
    if (_openaiApiKey == 'YOUR_OPENAI_API_KEY') {
      throw Exception('OpenAI API key not configured');
    }

    final prompt = _buildPrompt(name, skills, department, role);
    
    final response = await http.post(
      Uri.parse(_openaiBaseUrl),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_openaiApiKey',
      },
      body: jsonEncode({
        'model': 'gpt-3.5-turbo',
        'messages': [
          {
            'role': 'system',
            'content': 'You are an AI assistant that suggests relevant club tasks based on member skills and roles. Provide 3-5 specific, actionable task suggestions.',
          },
          {
            'role': 'user',
            'content': prompt,
          }
        ],
        'max_tokens': 300,
        'temperature': 0.7,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final content = data['choices'][0]['message']['content'];
      return _parseAISuggestions(content);
    } else {
      throw Exception('OpenAI API request failed: ${response.statusCode}');
    }
  }

  /// Build prompt for OpenAI API
  static String _buildPrompt(String name, List<String> skills, String department, String role) {
    return '''
Given a club member profile:
- Name: $name
- Department: $department
- Role: $role
- Skills: ${skills.join(', ')}

Suggest 3-5 specific, actionable club tasks that align with their skills and role. 
Focus on tasks that would benefit the club and help the member grow professionally.
Format each suggestion as a clear, actionable task title.
''';
  }

  /// Parse AI suggestions from response
  static List<String> _parseAISuggestions(String content) {
    final lines = content.split('\n');
    final suggestions = <String>[];
    
    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.isNotEmpty && 
          (trimmed.startsWith('-') || 
           trimmed.startsWith('•') || 
           trimmed.startsWith('1.') || 
           trimmed.startsWith('2.') || 
           trimmed.startsWith('3.') ||
           trimmed.startsWith('4.') ||
           trimmed.startsWith('5.'))) {
        suggestions.add(trimmed.replaceFirst(RegExp(r'^[-•\d.\s]+'), '').trim());
      }
    }
    
    return suggestions.take(5).toList();
  }

  /// Get suggestions from local mapping
  static List<String> _getLocalSuggestions(List<String> skills) {
    final suggestions = <String>{};
    
    for (final skill in skills) {
      final tasks = _taskMapping[skill] ?? [];
      suggestions.addAll(tasks);
    }
    
    return suggestions.take(5).toList();
  }

  /// Get skill distribution analytics
  static Map<String, int> getSkillDistribution(List<Member> members) {
    final skillCount = <String, int>{};
    
    for (final member in members) {
      for (final skill in member.skills) {
        skillCount[skill] = (skillCount[skill] ?? 0) + 1;
      }
    }
    
    return skillCount;
  }

  /// Get top skills
  static List<SkillAnalytics> getTopSkills(List<Member> members, {int limit = 5}) {
    final skillDistribution = getSkillDistribution(members);
    final totalMembers = members.length;
    
    final analytics = <SkillAnalytics>[];
    
    for (final entry in skillDistribution.entries) {
      final skill = entry.key;
      final count = entry.value;
      final percentage = totalMembers > 0 ? (count / totalMembers) * 100 : 0;
      
      // Get members with this skill
      final membersWithSkill = members
          .where((member) => member.skills.contains(skill))
          .map((member) => member.name)
          .toList();
      
      analytics.add(SkillAnalytics(
        skill: skill,
        count: count,
        percentage: percentage.toDouble(),
        members: membersWithSkill,
      ));
    }
    
    // Sort by count descending
    analytics.sort((a, b) => b.count.compareTo(a.count));
    
    return analytics.take(limit).toList();
  }

  /// Find best members for a task
  static List<Member> findBestMembersForTask(
    String taskTitle,
    List<String> requiredSkills,
    List<Member> members,
  ) {
    final scoredMembers = <MapEntry<Member, double>>[];
    
    for (final member in members) {
      double score = 0;
      
      // Calculate skill match score
      for (final requiredSkill in requiredSkills) {
        if (member.skills.contains(requiredSkill)) {
          score += 1.0;
        }
      }
      
      // Normalize score
      if (requiredSkills.isNotEmpty) {
        score = score / requiredSkills.length;
      }
      
      // Add bonus for leadership roles
      if (member.role.toLowerCase().contains('lead') || 
          member.role.toLowerCase().contains('core')) {
        score += 0.2;
      }
      
      scoredMembers.add(MapEntry(member, score));
    }
    
    // Sort by score descending
    scoredMembers.sort((a, b) => b.value.compareTo(a.value));
    
    return scoredMembers.map((entry) => entry.key).toList();
  }

  /// Generate task assignment recommendations
  static List<TaskAssignment> generateTaskAssignments(List<Member> members) {
    final assignments = <TaskAssignment>[];
    
    for (final member in members) {
      final suggestedTasks = _getLocalSuggestions(member.skills);
      
      assignments.add(TaskAssignment(
        memberId: member.id,
        memberName: member.name,
        skills: member.skills,
        suggestedTasks: suggestedTasks,
        status: 'Pending',
      ));
    }
    
    return assignments;
  }

  /// Get available skills list
  static List<String> getAvailableSkills() {
    return _taskMapping.keys.toList();
  }

  /// Get tasks for a specific skill
  static List<String> getTasksForSkill(String skill) {
    return _taskMapping[skill] ?? [];
  }
}
