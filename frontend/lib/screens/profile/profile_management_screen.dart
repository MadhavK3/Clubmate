import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animate_do/animate_do.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/animated_gradient_background.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';
import 'package:smart_club_hub/widgets/gradient_button.dart';
import 'package:smart_club_hub/models/profile_models.dart';
// import 'package:smart_club_hub/services/profile_backend_service.dart'; // Original import - commented out
import 'package:smart_club_hub/services/ai_task_allocator.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:smart_club_hub/providers/auth_provider.dart';
import 'package:smart_club_hub/screens/resume/resume_builder_screen.dart';


// ====================================================================
// FIX: MOCK ProfileBackendService for Frontend Demo/Testing
// This mock simulates the backend service calls required by this screen.
// ====================================================================

// --- Mock Data ---
final mockCurrentUser = {
  'email': 'admin@example.com',
  'name': 'Alex Johnson',
  'role': 'Core',
  'skills': ['Flutter', 'UI/UX', 'Leadership', 'Networking'],
  'profile_image_url': 'https://cdn.iconscout.com/icon/free/png-256/free-avatar-370-456322.png', // Mock URL
};

final mockMemberProfile = Member(
  id: '1',
  name: 'Alex Johnson',
  department: 'Computer Science',
  year: 'BE',
  role: 'Core',
  skills: ['Flutter', 'UI/UX', 'Leadership', 'Networking'],
  aiSuggestedTasks: ['Develop UI for Analytics', 'Coordinate Design Review', 'Mentor New Members'],
  status: 'Active',
  createdAt: DateTime.now().subtract(const Duration(days: 100)),
  updatedAt: DateTime.now(),
  email: 'alex@example.com',
  phone: '1234567890',
  profileImageUrl: 'https://cdn.iconscout.com/icon/free/png-256/free-avatar-370-456322.png', // Mock URL
);

// --- Mock Service Implementation ---
class ProfileBackendService {
  void initialize() {
    // Mock initialization
  }

  Future<Map<String, dynamic>?> getCurrentUser() async {
    // Simulate user being logged in
    return Future.value(mockCurrentUser);
  }

  Future<Member?> getCurrentUserProfile() async {
    // Simulate fetching the current user's profile
    return Future.delayed(const Duration(milliseconds: 300), () => mockMemberProfile);
  }

  Future<String> saveMemberProfile(Member member) async {
    // Mock save operation
    await Future.delayed(const Duration(milliseconds: 800));
    return 'mock_id_${DateTime.now().millisecondsSinceEpoch}';
  }

  Future<void> updateMemberAISuggestions(String memberId, List<String> suggestions) async {
    // Mock update of AI suggestions
    await Future.delayed(const Duration(milliseconds: 100));
  }
}
// ====================================================================

class ProfileManagementScreen extends ConsumerStatefulWidget {
  const ProfileManagementScreen({super.key});

  @override
  ConsumerState<ProfileManagementScreen> createState() => _ProfileManagementScreenState();
}

class _ProfileManagementScreenState extends ConsumerState<ProfileManagementScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _departmentController = TextEditingController();
  final _phoneController = TextEditingController();
  final _linkedinController = TextEditingController();
  final _githubController = TextEditingController();
  final _portfolioController = TextEditingController();

  String _selectedYear = 'FE';
  String _selectedRole = 'Member';
  List<String> _selectedSkills = [];
  List<String> _aiSuggestedTasks = [];
  bool _isLoading = false;
  bool _isGeneratingAI = false;
  Member? _currentMember;
  String _profileImageUrl = '';

  final List<String> _years = ['FE', 'SE', 'TE', 'BE'];
  final List<String> _roles = [
    'Member',
    'Core',
    'Lead',
    'Treasurer',
    'Designer',
    'Developer',
    'Marketing Head',
    'Event Manager',
    'Content Writer',
    'Photographer',
  ];

  @override
  void initState() {
    super.initState();
    // Initialize image URL from AuthProvider's state
    final user = ref.read(authProvider).user;
    if (user != null) {
      _profileImageUrl = user.profileImageUrl ?? '';
      _linkedinController.text = user.socialLinks?['linkedin'] ?? '';
      _githubController.text = user.socialLinks?['github'] ?? '';
      _portfolioController.text = user.socialLinks?['portfolio'] ?? '';
    }
    _loadCurrentMember();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _departmentController.dispose();
    _phoneController.dispose();
    _linkedinController.dispose();
    _githubController.dispose();
    _portfolioController.dispose();
    super.dispose();
  }

  Future<void> _loadCurrentMember() async {
    try {
      final profileService = ProfileBackendService();
      profileService.initialize();

      // Check if user is authenticated first
      final currentUserData = await profileService.getCurrentUser();
      if (currentUserData == null) {
        _showErrorSnackBar('Please log in first to view your profile');
        return;
      }

      final member = await profileService.getCurrentUserProfile();
      if (member != null) {
        setState(() {
          _currentMember = member;
          _nameController.text = member.name;
          _departmentController.text = member.department;
          _phoneController.text = member.phone;
          _selectedYear = member.year;
          _selectedRole = member.role;
          _selectedSkills = List.from(member.skills);
          _aiSuggestedTasks = List.from(member.aiSuggestedTasks);
          // Set initial image URL from the mocked profile if not already set by AuthProvider
          if (_profileImageUrl.isEmpty) {
            _profileImageUrl = member.profileImageUrl;
          }
        });
      }
    } catch (e) {
      _showErrorSnackBar('Failed to load profile: $e');
    }
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final profileService = ProfileBackendService();
      profileService.initialize();

      final currentUserData = await profileService.getCurrentUser();
      if (currentUserData == null) {
        _showErrorSnackBar('Please log in first to save your profile');
        return;
      }

      final member = Member(
        id: _currentMember?.id ?? 'mock_id',
        name: _nameController.text.trim(),
        department: _departmentController.text.trim(),
        year: _selectedYear,
        role: _selectedRole,
        skills: _selectedSkills,
        aiSuggestedTasks: _aiSuggestedTasks,
        status: 'Active',
        createdAt: _currentMember?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
        email: currentUserData['email'] ?? '',
        phone: _phoneController.text.trim(),
        profileImageUrl: _profileImageUrl,
      );

      final memberId = await profileService.saveMemberProfile(member);

      // Since this is a MOCK save, manually update auth state to mimic backend response
      ref.read(authProvider.notifier).refreshUser();

      setState(() {
        _currentMember = member.copyWith(id: memberId);
      });

      _showSuccessSnackBar('Profile saved successfully!');
    } catch (e) {
      _showErrorSnackBar('Failed to save profile: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _pickAndUploadImage() async {
    if (_isLoading) return;

    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);

    if (pickedFile == null) return;

    // Show loading state immediately for visual feedback
    setState(() {
      _isLoading = true;
    });

    try {
      final file = File(pickedFile.path);
      final authNotifier = ref.read(authProvider.notifier);
      final success = await authNotifier.updateProfileImage(file);

      if (success) {
        // Update local state from global state
        setState(() {
          _profileImageUrl = ref.read(authProvider).user!.profileImageUrl!;
        });
        _showSuccessSnackBar('Profile image uploaded successfully!');
      } else {
        // Read the specific error message from the state
        final errorMessage = ref.read(authProvider).error ?? 'Unknown upload error.';
        _showErrorSnackBar('Failed to upload image: $errorMessage');
      }
    } catch (e) {
      // This catches unexpected errors (like platform issues/permissions)
      // The MissingPluginException is caught here, fixed by a proper rebuild (see instructions)
      _showErrorSnackBar('An unexpected error occurred: ${e.toString()}');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _deleteProfileImage() async {
    if (_isLoading) return;

    // Show loading state immediately for visual feedback
    setState(() {
      _isLoading = true;
    });

    try {
      final authNotifier = ref.read(authProvider.notifier);
      final success = await authNotifier.deleteProfileImage();

      if (success) {
        // Update local state from global state
        setState(() {
          _profileImageUrl = '';
        });
        _showSuccessSnackBar('Profile image removed successfully!');
      } else {
        final errorMessage = ref.read(authProvider).error ?? 'Unknown deletion error.';
        _showErrorSnackBar('Failed to delete image: $errorMessage');
      }
    } catch (e) {
      _showErrorSnackBar('An unexpected error occurred: ${e.toString()}');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _generateAISuggestions() async {
    if (_selectedSkills.isEmpty) {
      _showErrorSnackBar('Please select at least one skill');
      return;
    }

    setState(() {
      _isGeneratingAI = true;
      _aiSuggestedTasks = [];
    });

    try {
      // NOTE: In a live environment, this calls a mock/real API (see ai_task_allocator.dart).
      // Here, we simulate fetching/generating tasks.
      final suggestions = await AITaskAllocator.generateAITaskSuggestions(
        name: _nameController.text.trim(),
        skills: _selectedSkills,
        department: _departmentController.text.trim(),
        role: _selectedRole,
      );

      setState(() {
        _aiSuggestedTasks = suggestions;
      });

      if (_currentMember != null) {
        final profileService = ProfileBackendService();
        profileService.initialize();
        await profileService.updateMemberAISuggestions(
          _currentMember!.id,
          suggestions,
        );
      }

      _showSuccessSnackBar('AI suggestions generated!');
    } catch (e) {
      _showErrorSnackBar('Failed to generate AI suggestions: $e');
    } finally {
      setState(() {
        _isGeneratingAI = false;
      });
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.success,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedGradientBackground(
        colors: [
          AppTheme.primaryPurple,
          AppTheme.primaryBlue,
          AppTheme.primaryPink,
        ],
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                SizedBox(height: 20.h),
                _buildProfilePictureSection(), // Profile Picture Section
                SizedBox(height: 20.h),
                _buildProfileForm(),
                if (_aiSuggestedTasks.isNotEmpty) ...[
                  SizedBox(height: 20.h),
                  _buildAISuggestions(),
                ],
                SizedBox(height: 20.h),
                _buildSkillInsights(),
                SizedBox(height: 20.h),
                _buildSocialLinksSection(),
                SizedBox(height: 40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return FadeInDown(
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.arrow_back_rounded,
              color: Colors.white,
              size: 24.w,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              'Profile Management',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              'AI Powered',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfilePictureSection() {
    return FadeInDown(
      child: GlassCard(
        backgroundColor: Colors.white.withOpacity(0.4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 120.w,
                    height: 120.h,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryPurple.withOpacity(0.5),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.5),
                        width: 4,
                      ),
                    ),
                    child: _profileImageUrl.isNotEmpty
                        ? ClipOval(
                            child: Image.network(
                              _profileImageUrl,
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                    value: loadingProgress.expectedTotalBytes != null
                                        ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                        : null,
                                  ),
                                );
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.person_rounded,
                                  color: Colors.white,
                                  size: 60.sp,
                                );
                              },
                            ),
                          )
                        : Icon(
                            Icons.person_rounded,
                            color: Colors.white,
                            size: 60.sp,
                          ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: InkWell(
                      onTap: _pickAndUploadImage,
                      child: Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryBlue,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          Icons.camera_alt_rounded,
                          color: Colors.white,
                          size: 20.w,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            if (_profileImageUrl.isNotEmpty)
              TextButton.icon(
                onPressed: _deleteProfileImage,
                icon: Icon(Icons.delete_forever_rounded, color: AppTheme.error),
                label: Text(
                  'Remove Profile Photo',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.error, fontWeight: FontWeight.w600),
                ),
              )
            else
              Text(
                'Upload a profile picture to personalize your account.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
            if (_isLoading)
              Padding(
                padding: EdgeInsets.only(top: 16.h),
                child: LinearProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryPurple),
                  backgroundColor: Colors.white.withOpacity(0.1),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileForm() {
    return FadeInUp(
      child: GlassCard(
        backgroundColor: Colors.white.withOpacity(0.4),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Personal Information',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20.h),

              // Name Field
              _buildTextField(
                controller: _nameController,
                label: 'Full Name',
                icon: Icons.person_rounded,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),

              SizedBox(height: 16.h),

              // Department Field
              _buildTextField(
                controller: _departmentController,
                label: 'Department',
                icon: Icons.school_rounded,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your department';
                  }
                  return null;
                },
              ),

              SizedBox(height: 16.h),

              // Phone Field
              _buildTextField(
                controller: _phoneController,
                label: 'Phone Number',
                icon: Icons.phone_rounded,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your phone number';
                  }
                  return null;
                },
              ),

              SizedBox(height: 20.h),

              // Year and Role Row
              Row(
                children: [
                  Expanded(
                    child: _buildDropdown(
                      label: 'Year',
                      value: _selectedYear,
                      items: _years,
                      onChanged: (value) {
                        setState(() {
                          _selectedYear = value!;
                        });
                      },
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: _buildDropdown(
                      label: 'Role',
                      value: _selectedRole,
                      items: _roles,
                      onChanged: (value) {
                        setState(() {
                          _selectedRole = value!;
                        });
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20.h),

              // Skills Selection
              _buildSkillsSelection(),

              SizedBox(height: 24.h),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: GradientButton(
                      text: 'Save Profile',
                      onPressed: _isLoading ? null : _saveProfile,
                      isLoading: _isLoading,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _isGeneratingAI ? null : _generateAISuggestions,
                      icon: _isGeneratingAI
                          ? SizedBox(
                              width: 16.w,
                              height: 16.h,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryPurple),
                              ),
                            )
                          : Icon(Icons.psychology_rounded, size: 16.w),
                      label: Text('AI Suggestions'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.primaryPurple,
                        side: BorderSide(color: AppTheme.primaryPurple),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16.h),

              // Resume Builder Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _navigateToResumeBuilder,
                  icon: const Icon(Icons.description_rounded),
                  label: const Text('Generate AI Resume'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.primaryBlue,
                    side: BorderSide(color: AppTheme.primaryBlue),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          style: const TextStyle(color: Colors.white),
          validator: validator,
          decoration: InputDecoration(
            hintText: 'Enter $label',
            hintStyle: TextStyle(
              color: Colors.white.withOpacity(0.6),
            ),
            prefixIcon: Icon(
              icon,
              color: Colors.white.withOpacity(0.6),
            ),
            filled: true,
            fillColor: Colors.white.withOpacity(0.1),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: AppTheme.primaryPurple,
                width: 2,
              ),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              style: const TextStyle(color: Colors.white),
              dropdownColor: AppTheme.darkSurface,
              onChanged: onChanged,
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item, style: const TextStyle(color: Colors.white),),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSkillsSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Skills',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: AITaskAllocator.getAvailableSkills().map((skill) {
            final isSelected = _selectedSkills.contains(skill);
            return GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _selectedSkills.remove(skill);
                  } else {
                    _selectedSkills.add(skill);
                  }
                });
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppTheme.primaryPurple
                      : Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isSelected
                        ? AppTheme.primaryPurple
                        : Colors.white.withOpacity(0.3),
                  ),
                ),
                child: Text(
                  skill,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildAISuggestions() {
    return FadeInUp(
      delay: const Duration(milliseconds: 200),
      child: GlassCard(
        backgroundColor: Colors.white.withOpacity(0.4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.psychology_rounded,
                  color: AppTheme.primaryPurple,
                  size: 24.w,
                ),
                SizedBox(width: 8.w),
                Text(
                  'AI Suggested Tasks',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            ..._aiSuggestedTasks.map((task) => Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: AppTheme.primaryPurple.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppTheme.primaryPurple.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.task_alt_rounded,
                      color: AppTheme.primaryPurple,
                      size: 20.w,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        task,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialLinksSection() {
    return FadeInUp(
      delay: const Duration(milliseconds: 600),
      child: GlassCard(
        backgroundColor: Colors.white.withOpacity(0.1),
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.link_rounded,
                    color: Colors.white,
                    size: 20.w,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'Social Links',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              _buildSocialLinkField(
                controller: _linkedinController,
                label: 'LinkedIn',
                icon: Icons.work_rounded,
                placeholder: 'https://linkedin.com/in/yourname',
              ),
              SizedBox(height: 12.h),
              _buildSocialLinkField(
                controller: _githubController,
                label: 'GitHub',
                icon: Icons.code_rounded,
                placeholder: 'https://github.com/yourname',
              ),
              SizedBox(height: 12.h),
              _buildSocialLinkField(
                controller: _portfolioController,
                label: 'Portfolio',
                icon: Icons.web_rounded,
                placeholder: 'https://yourname.com',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialLinkField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String placeholder,
  }) {
    return _buildTextField(
      controller: controller,
      label: label,
      icon: icon,
      validator: (value) {
        if (value != null && value.isNotEmpty && !Uri.parse(value).isAbsolute) {
          return 'Please enter a valid URL';
        }
        return null;
      },
    );
  }


  Widget _buildSkillInsights() {
    return FadeInUp(
      delay: const Duration(milliseconds: 400),
      child: GlassCard(
        backgroundColor: Colors.white.withOpacity(0.4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.analytics_rounded,
                  color: AppTheme.primaryBlue,
                  size: 24.w,
                ),
                SizedBox(width: 8.w),
                Text(
                  'Skill Insights',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            SizedBox(
              height: 200.h,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 2,
                  centerSpaceRadius: 40,
                  sections: _buildPieChartSections(),
                  // Add titles/legend manually if needed, for simplicity we rely on colors
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<PieChartSectionData> _buildPieChartSections() {
    if (_selectedSkills.isEmpty) {
      return [
        PieChartSectionData(
          color: Colors.grey.withOpacity(0.3),
          value: 100,
          title: 'No Skills',
          radius: 50,
          titleStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.white,
          ),
        ),
      ];
    }

    final colors = [
      AppTheme.primaryPurple,
      AppTheme.primaryBlue,
      AppTheme.primaryPink,
      AppTheme.secondaryPurple,
      AppTheme.secondaryBlue,
      AppTheme.success,
      AppTheme.warning,
    ];

    // Distribute value equally among selected skills for the pie chart effect
    final double valuePerSkill = 100 / _selectedSkills.length;

    return _selectedSkills.asMap().entries.map((entry) {
      final index = entry.key;
      final skill = entry.value;
      final color = colors[index % colors.length];

      // Truncate skill name for better display in the chart section
      final title = skill.length > 10 ? '${skill.substring(0, 10)}...' : skill;

      return PieChartSectionData(
        color: color,
        value: valuePerSkill,
        title: title,
        radius: 60.r,
        titleStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 10.sp,
        ),
        badgeWidget: Text(
          '${valuePerSkill.toInt()}%',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        badgePositionPercentageOffset: 0.9,
      );
    }).toList();
  }

  void _navigateToResumeBuilder() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ResumeBuilderScreen(),
      ),
    );
  }
}