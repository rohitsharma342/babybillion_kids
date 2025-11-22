import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/child_profile.dart';
import '../services/video_service.dart';
import '../utils/app_colors.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import 'paywall_screen.dart';

class ChildProfileCreationScreen extends StatefulWidget {
  const ChildProfileCreationScreen({super.key});

  @override
  State<ChildProfileCreationScreen> createState() =>
      _ChildProfileCreationScreenState();
}

class _ChildProfileCreationScreenState
    extends State<ChildProfileCreationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  DateTime? _selectedDate;
  String? _selectedAgeGroup;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter child\'s name';
    }
    if (value.trim().length < Constants.minNameLength) {
      return 'Name must be at least ${Constants.minNameLength} characters';
    }
    if (value.trim().length > Constants.maxNameLength) {
      return 'Name must be less than ${Constants.maxNameLength} characters';
    }
    return null;
  }

  String? _validateDate() {
    if (_selectedDate == null) {
      return 'Please select date of birth';
    }
    if (_selectedDate!.isAfter(DateTime.now())) {
      return 'Date of birth cannot be in the future';
    }
    return null;
  }

  String? _validateAgeGroup() {
    if (_selectedAgeGroup == null) {
      return 'Please select an age group';
    }
    return null;
  }

  void _addProfile() async {
    if (!_formKey.currentState!.validate()) return;
    if (_validateDate() != null || _validateAgeGroup() != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_validateDate() ?? _validateAgeGroup()!),
          backgroundColor: AppColors.errorColor,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final profile = ChildProfile(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text.trim(),
        dateOfBirth: _selectedDate!,
        ageGroup: _selectedAgeGroup!,
        createdAt: DateTime.now(),
      );

      context.read<VideoService>().addProfile(profile);

      _nameController.clear();
      setState(() {
        _selectedDate = null;
        _selectedAgeGroup = null;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile added successfully!'),
          backgroundColor: AppColors.successColor,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error adding profile: $e'),
          backgroundColor: AppColors.errorColor,
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 3)),
      firstDate: DateTime.now().subtract(const Duration(days: 365 * 10)),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: AppColors.primaryColor,
            ),
          ),
          child: child!,
        );
      },
    );

    if (date != null) {
      setState(() {
        _selectedDate = date;
      });
    }
  }

  void _proceedToPaywall() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const PaywallScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Create Child Profile',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Let\'s create a profile for your child',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 32),
                        TextFormField(
                          controller: _nameController,
                          validator: _validateName,
                          decoration: const InputDecoration(
                            labelText: 'Child\'s Name',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.child_care),
                          ),
                        ),
                        const SizedBox(height: 20),
                        GestureDetector(
                          onTap: _selectDate,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 16,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.calendar_today),
                                const SizedBox(width: 16),
                                Text(
                                  _selectedDate != null
                                      ? 'Date of Birth: ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                                      : 'Select Date of Birth',
                                  style: TextStyle(
                                    color: _selectedDate != null
                                        ? AppColors.textPrimary
                                        : AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        DropdownButtonFormField<String>(
                          value: _selectedAgeGroup,
                          decoration: const InputDecoration(
                            labelText: 'Age Group',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.groups),
                          ),
                          items: Constants.ageGroups
                              .map((group) => DropdownMenuItem(
                                    value: group,
                                    child: Text(group),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedAgeGroup = value;
                            });
                          },
                          validator: (value) => _validateAgeGroup(),
                        ),
                        const SizedBox(height: 32),
                        CustomButton(
                          onPressed: _isLoading ? null : _addProfile,
                          text: _isLoading ? 'Adding...' : 'Add Profile',
                          isLoading: _isLoading,
                        ),
                        const SizedBox(height: 24),
                        Consumer<VideoService>(
                          builder: (context, videoService, child) {
                            if (videoService.profiles.isEmpty) {
                              return const SizedBox.shrink();
                            }
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  'Added Profiles (${videoService.profiles.length})',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ...videoService.profiles.map(
                                  (profile) => Card(
                                    margin: const EdgeInsets.only(bottom: 8),
                                    child: ListTile(
                                      leading: const CircleAvatar(
                                        backgroundColor: AppColors.primaryColor,
                                        child: Icon(
                                          Icons.child_care,
                                          color: Colors.white,
                                        ),
                                      ),
                                      title: Text(profile.name),
                                      subtitle: Text(
                                        'Age: ${profile.age} years • ${profile.ageGroup}',
                                      ),
                                      trailing: IconButton(
                                        icon: const Icon(Icons.delete),
                                        onPressed: () {
                                          videoService.removeProfile(profile.id);
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Consumer<VideoService>(
                builder: (context, videoService, child) {
                  if (videoService.profiles.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  return CustomButton(
                    onPressed: _proceedToPaywall,
                    text: 'Next',
                    backgroundColor: AppColors.successColor,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}