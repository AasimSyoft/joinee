import '../../../../../common_libs.dart';

class CreateBusinessProfileScreen extends HookWidget {
  const CreateBusinessProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currentStep = useState<int>(0);
    final businessNameController = useTextEditingController();
    final descriptionController = useTextEditingController();
    final selectedServices = useState<Set<String>>({});
    final selectedTime = useState<String>('');
    final selectedLocation = useState<String>('');
    final experienceLevel = useState<String>('');
    final budget = useState<String>('₹500');

    final services = [
      'Weight Training',
      'Cardio Coaching',
      'Yoga Sessions',
      'Nutrition Planning',
      'Strength Training',
      'Flexibility Training',
    ];

    final timeSlots = [
      'Early Morning\n(5am - 8am)',
      'Morning\n(8am - 12pm)',
      'Afternoon\n(12pm - 6pm)',
      'Evening\n(6pm - 10pm)',
    ];

    final experienceLevels = [
      'Beginner',
      'Intermediate',
      'Advanced',
      'Professional',
    ];

    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(
            Icons.arrow_back,
            color: context.colorScheme.onSurface,
          ),
        ),
        title: Text(
          'Create Personal Trainer Profile',
          style: context.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: context.colorScheme.onSurface,
          ),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          // Horizontal Step Indicator
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: List.generate(6, (index) {
                final isActive = index == currentStep.value;
                final isCompleted = index < currentStep.value;

                return Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 4,
                          decoration: BoxDecoration(
                            color: isCompleted || isActive
                                ? context.colorScheme.primary
                                : context.colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      if (index < 5) gap8,
                    ],
                  ),
                );
              }),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: AppConstants.kDefaultPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Step indicator text
                  Text(
                    'Step ${currentStep.value + 1} of 6',
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurface.withOpacity(0.6),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  gap8,

                  // Step title
                  Text(
                    _getStepTitle(currentStep.value),
                    style: context.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: context.colorScheme.onSurface,
                    ),
                  ),
                  gap24,

                  // Step content
                  _buildStepContent(
                    context,
                    currentStep.value,
                    businessNameController,
                    descriptionController,
                    selectedServices,
                    selectedTime,
                    selectedLocation,
                    experienceLevel,
                    budget,
                    services,
                    timeSlots,
                    experienceLevels,
                  ),
                  gap32,
                ],
              ),
            ),
          ),

          // Navigation buttons
          Container(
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
                if (currentStep.value > 0) gap16,
                Expanded(
                  flex: currentStep.value > 0 ? 2 : 1,
                  child: ElevatedButton(
                    onPressed: () {
                      if (currentStep.value < 5) {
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
                      currentStep.value == 5 ? 'Create Profile' : 'Continue',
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
        return "What's your specialty?";
      case 1:
        return 'Choose your availability';
      case 2:
        return 'Where do you operate?';
      case 3:
        return 'What services do you offer?';
      case 4:
        return 'Tell us about your experience';
      case 5:
        return 'Set your pricing';
      default:
        return 'Create Profile';
    }
  }

  Widget _buildStepContent(
    BuildContext context,
    int step,
    TextEditingController businessNameController,
    TextEditingController descriptionController,
    ValueNotifier<Set<String>> selectedServices,
    ValueNotifier<String> selectedTime,
    ValueNotifier<String> selectedLocation,
    ValueNotifier<String> experienceLevel,
    ValueNotifier<String> budget,
    List<String> services,
    List<String> timeSlots,
    List<String> experienceLevels,
  ) {
    switch (step) {
      case 0:
        return _buildSpecialtyStep(context, businessNameController);
      case 1:
        return _buildAvailabilityStep(context, timeSlots, selectedTime);
      case 2:
        return _buildLocationStep(context, selectedLocation);
      case 3:
        return _buildServicesStep(context, services, selectedServices);
      case 4:
        return _buildExperienceStep(
          context,
          experienceLevels,
          experienceLevel,
          descriptionController,
        );
      case 5:
        return _buildPricingStep(context, budget);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildSpecialtyStep(
    BuildContext context,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'What type of personal training do you specialize in?',
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colorScheme.onSurface.withOpacity(0.8),
          ),
        ),
        gap16,
        Container(
          decoration: BoxDecoration(
            color: context.colorScheme.surfaceContainerHighest.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: context.colorScheme.outline.withOpacity(0.2),
            ),
          ),
          child: TextField(
            controller: controller,
            style: context.textTheme.bodyLarge,
            decoration: InputDecoration(
              hintText: 'e.g., Strength Training & Weight Loss',
              hintStyle: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSurface.withOpacity(0.6),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
            ),
          ),
        ),
        gap8,
        Text(
          'This will be your main service title',
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  Widget _buildAvailabilityStep(
    BuildContext context,
    List<String> timeSlots,
    ValueNotifier<String> selectedTime,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'When are you typically available for training sessions?',
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colorScheme.onSurface.withOpacity(0.8),
          ),
        ),
        gap16,

        // Preferred schedule card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: context.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(
                Icons.schedule,
                color: context.colorScheme.onPrimaryContainer,
              ),
              gap12,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Flexible Schedule',
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Available most days',
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onPrimaryContainer.withOpacity(
                        0.8,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        gap20,

        Text(
          'Preferred time slots:',
          style: context.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        gap12,
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          childAspectRatio: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: timeSlots
              .map((time) => _buildTimeSlotCard(context, time, selectedTime))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildTimeSlotCard(
    BuildContext context,
    String time,
    ValueNotifier<String> selectedTime,
  ) {
    final isSelected = selectedTime.value == time;
    final parts = time.split('\n');

    return GestureDetector(
      onTap: () => selectedTime.value = time,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? context.colorScheme.primary
              : context.colorScheme.surfaceContainerHighest.withOpacity(0.3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? context.colorScheme.primary
                : context.colorScheme.outline.withOpacity(0.2),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              parts[0],
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? context.colorScheme.onPrimary
                    : context.colorScheme.onSurface,
              ),
            ),
            if (parts.length > 1)
              Text(
                parts[1],
                style: context.textTheme.bodySmall?.copyWith(
                  color: isSelected
                      ? context.colorScheme.onPrimary.withOpacity(0.8)
                      : context.colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationStep(
    BuildContext context,
    ValueNotifier<String> selectedLocation,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Where do you provide personal training services?',
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colorScheme.onSurface.withOpacity(0.8),
          ),
        ),
        gap16,
        Container(
          decoration: BoxDecoration(
            color: context.colorScheme.surfaceContainerHighest.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: context.colorScheme.outline.withOpacity(0.2),
            ),
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Enter your city or area',
              hintStyle: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSurface.withOpacity(0.6),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
              suffixIcon: Icon(
                Icons.location_on,
                color: context.colorScheme.primary,
              ),
            ),
          ),
        ),
        gap20,

        // Service location options
        Column(
          children: [
            _buildLocationOption(
              context,
              Icons.home,
              'Home Visits',
              'Train clients at their location',
            ),
            gap12,
            _buildLocationOption(
              context,
              Icons.fitness_center,
              'Gym Sessions',
              'Meet clients at gym facilities',
            ),
            gap12,
            _buildLocationOption(
              context,
              Icons.park,
              'Outdoor Training',
              'Parks and open spaces',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLocationOption(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerHighest.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: context.colorScheme.primary),
          gap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subtitle,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurface.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          Checkbox(
            value: false,
            onChanged: (value) {},
            activeColor: context.colorScheme.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildServicesStep(
    BuildContext context,
    List<String> services,
    ValueNotifier<Set<String>> selectedServices,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'What training services do you offer?',
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colorScheme.onSurface.withOpacity(0.8),
          ),
        ),
        gap8,
        Text(
          'Select all that apply',
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
        gap16,
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          childAspectRatio: 1.5,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: services
              .map(
                (service) =>
                    _buildServiceCard(context, service, selectedServices),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildServiceCard(
    BuildContext context,
    String service,
    ValueNotifier<Set<String>> selectedServices,
  ) {
    final isSelected = selectedServices.value.contains(service);

    return GestureDetector(
      onTap: () {
        final newSet = Set<String>.from(selectedServices.value);
        if (isSelected) {
          newSet.remove(service);
        } else {
          newSet.add(service);
        }
        selectedServices.value = newSet;
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? context.colorScheme.primaryContainer
              : context.colorScheme.surfaceContainerHighest.withOpacity(0.3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? context.colorScheme.primary
                : context.colorScheme.outline.withOpacity(0.2),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _getServiceIcon(service),
              size: 32,
              color: isSelected
                  ? context.colorScheme.onPrimaryContainer
                  : context.colorScheme.onSurface,
            ),
            gap8,
            Text(
              service,
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: isSelected
                    ? context.colorScheme.onPrimaryContainer
                    : context.colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  IconData _getServiceIcon(String service) {
    switch (service.toLowerCase()) {
      case 'weight training':
        return Icons.fitness_center;
      case 'cardio coaching':
        return Icons.directions_run;
      case 'yoga sessions':
        return Icons.self_improvement;
      case 'nutrition planning':
        return Icons.restaurant_menu;
      case 'strength training':
        return Icons.sports_gymnastics;
      case 'flexibility training':
        return Icons.accessibility;
      default:
        return Icons.sports;
    }
  }

  Widget _buildExperienceStep(
    BuildContext context,
    List<String> experienceLevels,
    ValueNotifier<String> experienceLevel,
    TextEditingController descriptionController,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "What's your experience level?",
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colorScheme.onSurface.withOpacity(0.8),
          ),
        ),
        gap16,
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          childAspectRatio: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: experienceLevels
              .map(
                (level) =>
                    _buildExperienceCard(context, level, experienceLevel),
              )
              .toList(),
        ),
        gap24,
        Text(
          'Tell us about your background and qualifications',
          style: context.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        gap12,
        Container(
          decoration: BoxDecoration(
            color: context.colorScheme.surfaceContainerHighest.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: context.colorScheme.outline.withOpacity(0.2),
            ),
          ),
          child: TextField(
            controller: descriptionController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText:
                  'e.g., Certified personal trainer with 5 years experience. Specialized in weight loss and strength building...',
              hintStyle: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSurface.withOpacity(0.6),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExperienceCard(
    BuildContext context,
    String level,
    ValueNotifier<String> experienceLevel,
  ) {
    final isSelected = experienceLevel.value == level;

    return GestureDetector(
      onTap: () => experienceLevel.value = level,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? context.colorScheme.primary
              : context.colorScheme.surfaceContainerHighest.withOpacity(0.3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? context.colorScheme.primary
                : context.colorScheme.outline.withOpacity(0.2),
          ),
        ),
        child: Center(
          child: Text(
            level,
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: isSelected
                  ? context.colorScheme.onPrimary
                  : context.colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPricingStep(BuildContext context, ValueNotifier<String> budget) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Set your hourly rate',
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colorScheme.onSurface.withOpacity(0.8),
          ),
        ),
        gap8,
        Text(
          'You can always adjust this later based on client requirements',
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
        gap24,
        Center(
          child: Text(
            '${budget.value}/hour',
            style: context.textTheme.displayMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: context.colorScheme.primary,
            ),
          ),
        ),
        gap24,
        _buildNumberPad(context, budget),
        gap24,

        // Pricing suggestions
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: context.colorScheme.primaryContainer.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pricing Guidelines',
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              gap8,
              Text(
                '• Beginner trainers: ₹300-500/hour\n• Experienced trainers: ₹500-800/hour\n• Specialized training: ₹800-1200/hour',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurface.withOpacity(0.8),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNumberPad(BuildContext context, ValueNotifier<String> budget) {
    final numbers = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '0'];

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      childAspectRatio: 1.5,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        ...numbers.map((number) => _buildNumberButton(context, number, budget)),
        _buildBackspaceButton(context, budget),
      ],
    );
  }

  Widget _buildNumberButton(
    BuildContext context,
    String number,
    ValueNotifier<String> budget,
  ) {
    return GestureDetector(
      onTap: () {
        // Add number logic here
      },
      child: Container(
        decoration: BoxDecoration(
          color: context.colorScheme.surfaceContainerHighest.withOpacity(0.3),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            number,
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackspaceButton(
    BuildContext context,
    ValueNotifier<String> budget,
  ) {
    return GestureDetector(
      onTap: () {
        // Add backspace logic here
      },
      child: Container(
        decoration: BoxDecoration(
          color: context.colorScheme.surfaceContainerHighest.withOpacity(0.3),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Icon(
            Icons.backspace_outlined,
            color: context.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
