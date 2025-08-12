import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:file_picker/file_picker.dart';
import '../../../../../common_libs.dart';

class CreateYourProfileScreen extends HookWidget {
  const CreateYourProfileScreen({super.key});

  static const int totalSteps = 6;

  @override
  Widget build(BuildContext context) {
    final currentStep = useState<int>(0);

    // Step 1: User details
    final firstNameController = useTextEditingController();
    final lastNameController = useTextEditingController();
    final phoneController = useTextEditingController();
    final birthdate = useState<DateTime?>(null);

    // Step 2: Role & work status
    final workStatusOptions = [
      'Actively Looking',
      'Open to Opportunities',
      'Freelancing',
      'Working Full-Time, Exploring',
      'Career Break',
      'Mentoring/Advisory Only',
    ];
    final preferredWorkTypeOptions = [
      'Full-Time',
      'Part-Time',
      'Freelance / Contract',
      'Internship',
      'Remote-Only',
      'On-site / Hybrid',
    ];
    final selectedWorkStatus = useState<String?>(null);
    final selectedWorkTypes = useState<Set<String>>({});
    final availabilityChoice = useState<String>('Immediate');
    final availableFrom = useState<DateTime?>(null);

    // Step 3: Career copy setup
    final bioController = useTextEditingController();
    final currentRoleController = useTextEditingController();
    final companyController = useTextEditingController();
    final yearsOfExperienceController = useTextEditingController();
    final skills = useState<Set<String>>({});
    final industries = useState<Set<String>>({});
    final languages = useState<Set<String>>({});
    final achievementsController = useTextEditingController();
    final portfolioController = useTextEditingController();
    final promptsController = useTextEditingController();
    final newTagController = useTextEditingController();

    // Step 4: Job preferences
    final preferredTitles = useState<Set<String>>({});
    final preferredIndustries = useState<Set<String>>({});
    final preferredLocations = useState<Set<String>>({});
    final salaryRangeController = useTextEditingController();
    final companySize = useState<String>('Any');
    final remotePreference = useState<String>('Hybrid');

    // Step 5: AI interaction settings
    final whoCanTalk = useState<String>('Recruiters Only');
    final askMeIfUnsure = useState<bool>(true);

    // Step 6: Finalization
    final usernameController = useTextEditingController();

    // Resume file state
    final selectedResumeFile = useState<PlatformFile?>(null);

    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        title: Text(_getStepTitle(currentStep.value)),
      ),
      body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
              padding: AppConstants.kDefaultPadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),
                      _buildStepContent(
                        context,
                    currentStep.value,
                    firstNameController,
                    lastNameController,
                    phoneController,
                    birthdate,
                    workStatusOptions,
                    preferredWorkTypeOptions,
                    selectedWorkStatus,
                    selectedWorkTypes,
                    availabilityChoice,
                    availableFrom,
                    bioController,
                    currentRoleController,
                    companyController,
                    yearsOfExperienceController,
                    skills,
                    industries,
                    languages,
                    achievementsController,
                    portfolioController,
                    promptsController,
                    newTagController,
                    preferredTitles,
                    preferredIndustries,
                    preferredLocations,
                    salaryRangeController,
                    companySize,
                    remotePreference,
                    whoCanTalk,
                    askMeIfUnsure,
                    usernameController,
                    selectedResumeFile,
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),

          // Navigation buttons
          Padding(
            padding: AppConstants.kDefaultPadding,
            child: Row(
              children: [
                if (currentStep.value > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => currentStep.value--,
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: context.colorScheme.outline),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text(
                        'Back',
                        style: TextStyle(color: context.colorScheme.onSurface),
                      ),
                    ),
                  ),
                if (currentStep.value > 0) const SizedBox(width: 16),
                Expanded(
                  flex: currentStep.value > 0 ? 2 : 1,
                child: ElevatedButton(
                    onPressed: () {
                      if (currentStep.value < totalSteps - 1) {
                        currentStep.value++;
                          } else {
                            context.goNamed(Routes.home.name);
                          }
                    },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.colorScheme.primary,
                    foregroundColor: context.colorScheme.onPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                      currentStep.value == totalSteps - 1
                          ? 'Publish'
                          : 'Continue',
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: context.colorScheme.onPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        ],
      ),
    );
  }

  String _getStepTitle(int step) {
    switch (step) {
      case 0:
        return 'User Details';
      case 1:
        return 'Define Role & Work Status';
      case 2:
        return 'Career Copy Setup (AI Profile Training)';
      case 3:
        return 'Job Preferences';
      case 4:
        return 'AI Interaction Settings';
      case 5:
        return 'Finalization & Go Live';
      default:
        return 'Create Profile';
    }
  }

  Widget _buildStepContent(
    BuildContext context,
    int step,
    TextEditingController firstNameController,
    TextEditingController lastNameController,
    TextEditingController phoneController,
    ValueNotifier<DateTime?> birthdate,
    List<String> workStatusOptions,
    List<String> preferredWorkTypeOptions,
    ValueNotifier<String?> selectedWorkStatus,
    ValueNotifier<Set<String>> selectedWorkTypes,
    ValueNotifier<String> availabilityChoice,
    ValueNotifier<DateTime?> availableFrom,
    TextEditingController bioController,
    TextEditingController currentRoleController,
    TextEditingController companyController,
    TextEditingController yearsOfExperienceController,
    ValueNotifier<Set<String>> skills,
    ValueNotifier<Set<String>> industries,
    ValueNotifier<Set<String>> languages,
    TextEditingController achievementsController,
    TextEditingController portfolioController,
    TextEditingController promptsController,
    TextEditingController newTagController,
    ValueNotifier<Set<String>> preferredTitles,
    ValueNotifier<Set<String>> preferredIndustries,
    ValueNotifier<Set<String>> preferredLocations,
    TextEditingController salaryRangeController,
    ValueNotifier<String> companySize,
    ValueNotifier<String> remotePreference,
    ValueNotifier<String> whoCanTalk,
    ValueNotifier<bool> askMeIfUnsure,
    TextEditingController usernameController,
    ValueNotifier<PlatformFile?> selectedResumeFile,
  ) {
    switch (step) {
      case 0:
        return _buildUserDetails(
          context,
          firstNameController,
          lastNameController,
          phoneController,
          birthdate,
        );
      case 1:
        return _buildRoleAndStatus(
          context,
          workStatusOptions,
          preferredWorkTypeOptions,
          selectedWorkStatus,
          selectedWorkTypes,
          availabilityChoice,
          availableFrom,
        );
      case 2:
        return _buildCareerCopy(
          context,
          bioController,
          currentRoleController,
          companyController,
          yearsOfExperienceController,
          skills,
          industries,
          languages,
          achievementsController,
          portfolioController,
          promptsController,
          newTagController,
          selectedResumeFile,
        );
      case 3:
        return _buildJobPreferences(
          context,
          preferredTitles,
          preferredIndustries,
          preferredLocations,
          salaryRangeController,
          companySize,
          remotePreference,
        );
      case 4:
        return _buildAiInteractionSettings(
          context,
          whoCanTalk,
          askMeIfUnsure,
        );
      case 5:
        return _buildFinalization(context, usernameController);
      default:
        return const SizedBox.shrink();
    }
  }

  // Step 1
  Widget _buildUserDetails(
    BuildContext context,
    TextEditingController firstNameController,
    TextEditingController lastNameController,
    TextEditingController phoneController,
    ValueNotifier<DateTime?> birthdate,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Legal name', style: context.textTheme.titleMedium),
        const SizedBox(height: 8),
        _textField(context, controller: firstNameController, hint: 'First name on ID'),
        const SizedBox(height: 12),
        _textField(context, controller: lastNameController, hint: 'Last name on ID'),
        const SizedBox(height: 8),
        Text(
          'Make sure this matches the name on your government ID. If you go by another name, you can add a preferred first name.',
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 24),
        Text('Date of birth', style: context.textTheme.titleMedium),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () async {
            final now = DateTime.now();
            final picked = await showDatePicker(
              context: context,
              initialDate: DateTime(now.year - 18, now.month, now.day),
              firstDate: DateTime(1900),
              lastDate: now,
            );
            if (picked != null) birthdate.value = picked;
          },
          child: _readOnlyField(
            context,
            label: birthdate.value == null
                ? 'Birthdate'
                : '${birthdate.value!.year}-${birthdate.value!.month.toString().padLeft(2, '0')}-${birthdate.value!.day.toString().padLeft(2, '0')}',
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "To sign up, you need to be at least 18. Your birthday won't be shared with other people.",
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 24),
        Text('Phone number', style: context.textTheme.titleMedium),
        const SizedBox(height: 8),
        _textField(
          context,
          controller: phoneController,
          hint: 'Phone number',
          keyboardType: TextInputType.phone,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        const SizedBox(height: 8),
        Text(
          "We'll use this to send you job updates and important notifications.",
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  // Step 2
  Widget _buildRoleAndStatus(
    BuildContext context,
    List<String> workStatusOptions,
    List<String> preferredWorkTypeOptions,
    ValueNotifier<String?> selectedWorkStatus,
    ValueNotifier<Set<String>> selectedWorkTypes,
    ValueNotifier<String> availabilityChoice,
    ValueNotifier<DateTime?> availableFrom,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Current Work Status', style: context.textTheme.titleMedium),
        const SizedBox(height: 12),
        Wrap(
          // spacing: 8,
          // runSpacing: 8,
          children: workStatusOptions.map((status) {
            final isSelected = selectedWorkStatus.value == status;
            return ChoiceChip(
              label: Text(status),
              selected: isSelected,
              onSelected: (_) => selectedWorkStatus.value = status,
            );
          }).toList(),
        ),
        const SizedBox(height: 24),
        Text('Preferred Work Type', style: context.textTheme.titleMedium),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: preferredWorkTypeOptions.map((type) {
            final isSelected = selectedWorkTypes.value.contains(type);
            return FilterChip(
              label: Text(type),
              selected: isSelected,
              onSelected: (value) {
                final updated = Set<String>.from(selectedWorkTypes.value);
                if (value) {
                  updated.add(type);
                } else {
                  updated.remove(type);
                }
                selectedWorkTypes.value = updated;
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 24),
        Text('Available From', style: context.textTheme.titleMedium),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: [
            for (final option in ['Immediate', '1 week', 'Custom date'])
              ChoiceChip(
                label: Text(option),
                selected: availabilityChoice.value == option,
                onSelected: (_) async {
                  availabilityChoice.value = option;
                  if (option == 'Custom date') {
                    final now = DateTime.now();
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: now.add(const Duration(days: 7)),
                      firstDate: now,
                      lastDate: now.add(const Duration(days: 365 * 2)),
                    );
                    if (picked != null) availableFrom.value = picked;
                  } else {
                    availableFrom.value = null;
                  }
                },
              ),
          ],
        ),
        if (availabilityChoice.value == 'Custom date' && availableFrom.value != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              'Selected: ${availableFrom.value!.year}-${availableFrom.value!.month.toString().padLeft(2, '0')}-${availableFrom.value!.day.toString().padLeft(2, '0')}',
              style: context.textTheme.bodyMedium,
            ),
          ),
      ],
    );
  }

  // Step 3
  Widget _buildCareerCopy(
    BuildContext context,
    TextEditingController bioController,
    TextEditingController currentRoleController,
    TextEditingController companyController,
    TextEditingController yearsOfExperienceController,
    ValueNotifier<Set<String>> skills,
    ValueNotifier<Set<String>> industries,
    ValueNotifier<Set<String>> languages,
    TextEditingController achievementsController,
    TextEditingController portfolioController,
    TextEditingController promptsController,
    TextEditingController newTagController,
    ValueNotifier<PlatformFile?> selectedResumeFile,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Basic Career Information Section
        _buildSectionHeader(context, 'Basic Career Information'),
        _labeledMultiline(context, 'Short Bio / Elevator Pitch', bioController,
            hint: 'e.g., I\'m a React developer with 5+ years of building SaaS apps…'),
        const SizedBox(height: 16),
        _labeledField(context, 'Current Role / Title', currentRoleController,
            hint: 'e.g., Senior React Developer'),
        const SizedBox(height: 12),
        _labeledField(context, 'Company (Current/Most Recent)',
            companyController, hint: 'e.g., Acme Corp'),
        const SizedBox(height: 12),
        _labeledField(context, 'Years of Experience',
            yearsOfExperienceController,
            hint: 'e.g., 5',
            keyboardType: TextInputType.number,
            formatters: [FilteringTextInputFormatter.digitsOnly]),
        
        const SizedBox(height: 32),
        
        // Skills & Expertise Section
        _buildSectionHeader(context, 'Skills & Expertise'),
        _tagEditor(context, 'Key Skills', skills, newTagController,
            placeholder: 'Add a skill (e.g., Flutter, UI/UX, SEO)'),
        const SizedBox(height: 16),
        _tagEditor(context, 'Industries of Interest', industries,
            newTagController,
            placeholder: 'Add an industry (e.g., FinTech, HealthTech)'),
        const SizedBox(height: 16),
        _tagEditor(context, 'Languages Spoken', languages, newTagController,
            placeholder: 'Add a language (e.g., English, Hindi)'),
        
        const SizedBox(height: 32),
        
        // Professional Highlights Section
        _buildSectionHeader(context, 'Professional Highlights'),
        _labeledMultiline(context, 'Achievements or Highlights',
            achievementsController,
            hint: 'Awards, recognitions, notable projects…'),
        const SizedBox(height: 16),
        _labeledField(context, 'Portfolio / GitHub / LinkedIn / Personal Website',
            portfolioController,
            hint: 'Paste links separated by commas'),
        const SizedBox(height: 16),
        _labeledMultiline(context, 'Custom Training Prompts', promptsController,
            hint: 'e.g., "Tell me about a time you handled a product launch delay."'),
        
        const SizedBox(height: 32),
        
        // Documents & Attachments Section
        _buildSectionHeader(context, 'Documents & Attachments'),
        Text(
          'Upload your resume to train your AI profile. PDF format recommended.',
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 16),
        
        // Show selected file if exists
        if (selectedResumeFile.value != null)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: context.colorScheme.primaryContainer.withOpacity(0.3),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: context.colorScheme.primary.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                Icon(Icons.description, color: context.colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        selectedResumeFile.value!.name,
                        style: context.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        'Size: ${(selectedResumeFile.value!.size / 1024).toStringAsFixed(1)} KB',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colorScheme.onSurface.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => selectedResumeFile.value = null,
                  icon: Icon(Icons.close, color: context.colorScheme.error),
                  tooltip: 'Remove file',
                ),
              ],
            ),
          )
        else
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceContainerHighest.withOpacity(0.3),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: context.colorScheme.outline.withOpacity(0.2),
                style: BorderStyle.solid,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.upload_file_outlined,
                  color: context.colorScheme.outline.withOpacity(0.7),
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'No resume uploaded yet',
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                ),
              ],
            ),
          ),
        
        const SizedBox(height: 16),
        
        _attachmentButton(context, selectedResumeFile.value != null ? 'Change Resume' : 'Upload Resume (PDF)', selectedResumeFile),
      ],
    );
  }

  // Step 4
  Widget _buildJobPreferences(
    BuildContext context,
    ValueNotifier<Set<String>> preferredTitles,
    ValueNotifier<Set<String>> preferredIndustries,
    ValueNotifier<Set<String>> preferredLocations,
    TextEditingController salaryRangeController,
    ValueNotifier<String> companySize,
    ValueNotifier<String> remotePreference,
  ) {
    final tempTagController = TextEditingController();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _tagEditor(context, 'Preferred Job Titles / Roles', preferredTitles,
            tempTagController,
            placeholder: 'Add a title (e.g., Product Manager)'),
        const SizedBox(height: 16),
        _tagEditor(context, 'Preferred Industry Domains', preferredIndustries,
            tempTagController,
            placeholder: 'Add a domain (e.g., E-commerce)'),
        const SizedBox(height: 16),
        _tagEditor(context, 'Preferred Locations', preferredLocations,
            tempTagController,
            placeholder: 'Add a location (e.g., Bengaluru, Remote)'),
        const SizedBox(height: 16),
        _labeledField(context, 'Preferred Salary Range', salaryRangeController,
            hint: "e.g., ₹12–18 LPA"),
        const SizedBox(height: 16),
        Text('Preferred Company Size', style: context.textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final size in ['Startup', 'Mid', 'Large', 'Any'])
              ChoiceChip(
                label: Text(size),
                selected: companySize.value == size,
                onSelected: (_) => companySize.value = size,
              ),
          ],
        ),
        const SizedBox(height: 16),
        Text('Open to Remote Work?', style: context.textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final option in ['Yes', 'No', 'Hybrid'])
              ChoiceChip(
                label: Text(option),
                selected: remotePreference.value == option,
                onSelected: (_) => remotePreference.value = option,
              ),
          ],
        ),
      ],
    );
  }

  // Step 5
  Widget _buildAiInteractionSettings(
    BuildContext context,
    ValueNotifier<String> whoCanTalk,
    ValueNotifier<bool> askMeIfUnsure,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Who can talk to your AI copy?',
            style: context.textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final option in ['Recruiters Only', 'Anyone with Link', 'Private (Me Only)'])
              ChoiceChip(
                label: Text(option),
                selected: whoCanTalk.value == option,
                onSelected: (_) => whoCanTalk.value = option,
              ),
          ],
        ),
        const SizedBox(height: 16),
        CheckboxListTile(
          value: askMeIfUnsure.value,
          onChanged: (v) => askMeIfUnsure.value = v ?? false,
          title: const Text('Ask me if unsure'),
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
        ),
      ],
    );
  }

  // Step 6
  Widget _buildFinalization(
    BuildContext context,
    TextEditingController usernameController,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Preview AI Career Copy', style: context.textTheme.titleMedium),
        const SizedBox(height: 8),
        Text(
          'You can publish now or continue training later.',
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 16),
        _labeledField(context, 'Claim Smart Link', usernameController,
            hint: 'joinee.com/username'),
        const SizedBox(height: 8),
        Text(
          'Your public profile will be available at this link.',
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  // Helpers
  Widget _textField(
    BuildContext context, {
    required TextEditingController controller,
    required String hint,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerHighest.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }

  Widget _labeledField(
    BuildContext context,
    String label,
    TextEditingController controller, {
    String? hint,
    TextInputType? keyboardType,
    List<TextInputFormatter>? formatters,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: context.textTheme.titleMedium),
        const SizedBox(height: 8),
        _textField(
          context,
          controller: controller,
          hint: hint ?? label,
          keyboardType: keyboardType,
          inputFormatters: formatters,
        ),
      ],
    );
  }

  Widget _labeledMultiline(
    BuildContext context,
    String label,
    TextEditingController controller, {
    String? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: context.textTheme.titleMedium),
        const SizedBox(height: 8),
        Container(
        decoration: BoxDecoration(
            color: context.colorScheme.surfaceContainerHighest
                .withOpacity(0.3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: context.colorScheme.outline.withOpacity(0.2),
            ),
          ),
          child: TextField(
            controller: controller,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: hint ?? label,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
            ),
              ),
            ),
          ],
    );
  }

  Widget _readOnlyField(BuildContext context, {required String label}) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerHighest.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.colorScheme.outline.withOpacity(0.2),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: context.textTheme.bodyLarge),
          Icon(Icons.keyboard_arrow_down, color: context.colorScheme.outline),
        ],
      ),
    );
  }

  Widget _tagEditor(
    BuildContext context,
    String label,
    ValueNotifier<Set<String>> tags,
    TextEditingController inputController, {
    String placeholder = 'Add item',
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: context.textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
                      children: [
            ...tags.value.map((t) => InputChip(
                  label: Text(t),
                  onDeleted: () {
                    final updated = Set<String>.from(tags.value)..remove(t);
                    tags.value = updated;
                  },
                )),
            SizedBox(
              width: 240,
              child: _textField(
                context,
                controller: inputController,
                hint: placeholder,
              ),
            ),
            FilledButton.tonal(
              onPressed: () {
                final value = inputController.text.trim();
                if (value.isEmpty) return;
                final updated = Set<String>.from(tags.value)..add(value);
                tags.value = updated;
                inputController.clear();
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _attachmentButton(BuildContext context, String label, ValueNotifier<PlatformFile?> selectedFile) {
    return OutlinedButton.icon(
      onPressed: () async {
        try {
          final result = await FilePicker.platform.pickFiles(
            type: FileType.custom,
            allowedExtensions: ['pdf'],
            withData: true,
          );

          if (result != null) {
            selectedFile.value = result.files.first;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Resume uploaded: ${result.files.first.name}'),
                backgroundColor: context.colorScheme.primary,
              ),
            );
          }
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error picking file: $e'),
              backgroundColor: context.colorScheme.error,
            ),
          );
        }
      },
      icon: const Icon(Icons.upload_file),
      label: Text(label),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        title,
        style: context.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: context.colorScheme.onSurface,
        ),
      ),
    );
  }
}