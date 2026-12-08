import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_club_hub/models/models.dart';
import 'package:smart_club_hub/services/api_service.dart';
import 'package:smart_club_hub/providers/auth_provider.dart';

// Club State
class ClubState {
  final bool isLoading;
  final List<Club> clubs;
  final List<ClubMember> members;
  final String? error;

  ClubState({
    this.isLoading = false,
    this.clubs = const [],
    this.members = const [],
    this.error,
  });

  ClubState copyWith({
    bool? isLoading,
    List<Club>? clubs,
    List<ClubMember>? members,
    String? error,
  }) {
    return ClubState(
      isLoading: isLoading ?? this.isLoading,
      clubs: clubs ?? this.clubs,
      members: members ?? this.members,
      error: error,
    );
  }
}

// Club Notifier
class ClubNotifier extends StateNotifier<ClubState> {
  final ApiService _apiService;

  ClubNotifier(this._apiService) : super(ClubState());

  Future<void> loadUserClubs() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final clubsData = await _apiService.getUserClubs();
      final clubs = clubsData.map((data) => Club.fromJson(data['club'])).toList();
      
      state = state.copyWith(
        isLoading: false,
        clubs: clubs,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<bool> createClub(String name, String description) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final clubData = await _apiService.createClub(
        name: name,
        description: description,
      );
      final club = Club.fromJson(clubData);
      
      state = state.copyWith(
        isLoading: false,
        clubs: [...state.clubs, club],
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

  Future<void> loadClubMembers(String clubId) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final membersData = await _apiService.getClubMembers(clubId);
      final members = membersData.map((data) => ClubMember.fromJson(data)).toList();
      
      state = state.copyWith(
        isLoading: false,
        members: members,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<bool> joinClub(String clubId) async {
    try {
      await _apiService.joinClub(clubId);
      await loadUserClubs(); // Refresh clubs list
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }
}

// Club Provider
final clubProvider = StateNotifierProvider<ClubNotifier, ClubState>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return ClubNotifier(apiService);
});

// Task State
class TaskState {
  final bool isLoading;
  final List<Task> tasks;
  final List<AIRecommendation> recommendations;
  final AnalyticsData? analytics;
  final String? error;

  TaskState({
    this.isLoading = false,
    this.tasks = const [],
    this.recommendations = const [],
    this.analytics,
    this.error,
  });

  TaskState copyWith({
    bool? isLoading,
    List<Task>? tasks,
    List<AIRecommendation>? recommendations,
    AnalyticsData? analytics,
    String? error,
  }) {
    return TaskState(
      isLoading: isLoading ?? this.isLoading,
      tasks: tasks ?? this.tasks,
      recommendations: recommendations ?? this.recommendations,
      analytics: analytics ?? this.analytics,
      error: error,
    );
  }
}

// Task Notifier
class TaskNotifier extends StateNotifier<TaskState> {
  final ApiService _apiService;

  TaskNotifier(this._apiService) : super(TaskState());

  Future<void> loadTasks(String clubId) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final tasksData = await _apiService.getTasks(clubId);
      final tasks = tasksData.map((data) => Task.fromJson(data)).toList();
      
      state = state.copyWith(
        isLoading: false,
        tasks: tasks,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<bool> createTask(String clubId, Map<String, dynamic> taskData) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final taskResponse = await _apiService.createTask(clubId, taskData);
      final task = Task.fromJson(taskResponse);
      
      state = state.copyWith(
        isLoading: false,
        tasks: [...state.tasks, task],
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

  Future<bool> updateTask(String clubId, String taskId, Map<String, dynamic> taskData) async {
    try {
      final taskResponse = await _apiService.updateTask(clubId, taskId, taskData);
      final updatedTask = Task.fromJson(taskResponse);
      
      final updatedTasks = state.tasks.map((task) {
        return task.id == taskId ? updatedTask : task;
      }).toList();
      
      state = state.copyWith(tasks: updatedTasks);
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  Future<void> loadAIRecommendations(String clubId) async {
    try {
      final recommendationsData = await _apiService.getAIRecommendations(clubId);
      final recommendations = recommendationsData.map((data) => AIRecommendation.fromJson(data)).toList();
      
      state = state.copyWith(recommendations: recommendations);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> loadAnalytics(String clubId) async {
    try {
      final analyticsData = await _apiService.getClubAnalytics(clubId);
      final analytics = AnalyticsData.fromJson(analyticsData);
      
      state = state.copyWith(analytics: analytics);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }
}

// Task Provider
final taskProvider = StateNotifierProvider<TaskNotifier, TaskState>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return TaskNotifier(apiService);
});

// Event State
class EventState {
  final bool isLoading;
  final List<Event> events;
  final Map<String, dynamic>? aiSuggestions;
  final String? error;

  EventState({
    this.isLoading = false,
    this.events = const [],
    this.aiSuggestions,
    this.error,
  });

  EventState copyWith({
    bool? isLoading,
    List<Event>? events,
    Map<String, dynamic>? aiSuggestions,
    String? error,
  }) {
    return EventState(
      isLoading: isLoading ?? this.isLoading,
      events: events ?? this.events,
      aiSuggestions: aiSuggestions ?? this.aiSuggestions,
      error: error,
    );
  }
}

// Event Notifier
class EventNotifier extends StateNotifier<EventState> {
  final ApiService _apiService;

  EventNotifier(this._apiService) : super(EventState());

  Future<void> loadEvents(String clubId) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final eventsData = await _apiService.getEvents(clubId);
      final events = eventsData.map((data) => Event.fromJson(data)).toList();
      
      state = state.copyWith(
        isLoading: false,
        events: events,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<bool> createEvent(String clubId, Map<String, dynamic> eventData) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final eventResponse = await _apiService.createEvent(clubId, eventData);
      final event = Event.fromJson(eventResponse);
      
      state = state.copyWith(
        isLoading: false,
        events: [...state.events, event],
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

  Future<void> loadAISuggestions(String clubId) async {
    try {
      final suggestions = await _apiService.getAIEventSuggestions(clubId);
      state = state.copyWith(aiSuggestions: suggestions);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }
}

// Event Provider
final eventProvider = StateNotifierProvider<EventNotifier, EventState>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return EventNotifier(apiService);
});

// Finance State
class FinanceState {
  final bool isLoading;
  final List<FinanceRecord> records;
  final Map<String, dynamic>? analytics;
  final String? error;

  FinanceState({
    this.isLoading = false,
    this.records = const [],
    this.analytics,
    this.error,
  });

  FinanceState copyWith({
    bool? isLoading,
    List<FinanceRecord>? records,
    Map<String, dynamic>? analytics,
    String? error,
  }) {
    return FinanceState(
      isLoading: isLoading ?? this.isLoading,
      records: records ?? this.records,
      analytics: analytics ?? this.analytics,
      error: error,
    );
  }
}

// Finance Notifier
class FinanceNotifier extends StateNotifier<FinanceState> {
  final ApiService _apiService;

  FinanceNotifier(this._apiService) : super(FinanceState());

  Future<void> loadFinanceRecords(String clubId) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final recordsData = await _apiService.getFinanceRecords(clubId);
      final records = recordsData.map((data) => FinanceRecord.fromJson(data)).toList();
      
      state = state.copyWith(
        isLoading: false,
        records: records,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<bool> createFinanceRecord(String clubId, Map<String, dynamic> recordData) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final recordResponse = await _apiService.createFinanceRecord(clubId, recordData);
      final record = FinanceRecord.fromJson(recordResponse);
      
      state = state.copyWith(
        isLoading: false,
        records: [...state.records, record],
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

  Future<void> loadFinanceAnalytics(String clubId) async {
    try {
      final analytics = await _apiService.getFinanceAnalytics(clubId);
      state = state.copyWith(analytics: analytics);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }
}

// Finance Provider
final financeProvider = StateNotifierProvider<FinanceNotifier, FinanceState>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return FinanceNotifier(apiService);
});

// Alumni State
class AlumniState {
  final bool isLoading;
  final List<AlumniMentor> mentors;
  final List<AlumniConnectionRequest> requests;
  final String? error;

  AlumniState({
    this.isLoading = false,
    this.mentors = const [],
    this.requests = const [],
    this.error,
  });

  AlumniState copyWith({
    bool? isLoading,
    List<AlumniMentor>? mentors,
    List<AlumniConnectionRequest>? requests,
    String? error,
  }) {
    return AlumniState(
      isLoading: isLoading ?? this.isLoading,
      mentors: mentors ?? this.mentors,
      requests: requests ?? this.requests,
      error: error,
    );
  }
}

// Alumni Notifier
class AlumniNotifier extends StateNotifier<AlumniState> {
  final ApiService _apiService;

  AlumniNotifier(this._apiService) : super(AlumniState());

  Future<void> loadMentors() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final mentorsData = await _apiService.getAlumniMentors();
      final mentors = mentorsData.map((data) => AlumniMentor.fromJson(data)).toList();
      
      state = state.copyWith(
        isLoading: false,
        mentors: mentors,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<bool> requestConnection(Map<String, dynamic> requestData) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final requestResponse = await _apiService.requestAlumniConnection(requestData);
      final request = AlumniConnectionRequest.fromJson(requestResponse);
      
      state = state.copyWith(
        isLoading: false,
        requests: [...state.requests, request],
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
}

// Alumni Provider
final alumniProvider = StateNotifierProvider<AlumniNotifier, AlumniState>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return AlumniNotifier(apiService);
});

