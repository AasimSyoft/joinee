import '../../../../../common_libs.dart';
import '../../../../core/widgets/text_field_widget.dart';

class CreateListingScreen extends HookConsumerWidget {
  const CreateListingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pageController = usePageController();
    final currentPage = useState(0);

    final titleController = useTextEditingController();
    final descriptionController = useTextEditingController();
    final priceController = useTextEditingController();
    final locationController = useTextEditingController();

    final selectedCategory = useState<String?>(null);
    final selectedMedia = useState<List<String>>([]);
    final isFree = useState(false);
    final isPublic = useState(true);

    final pages = [
      'Category',
      'Details',
      'Media & Price',
      'Review & Publish',
    ];

    void goToNextPage() {
      if (currentPage.value < pages.length - 1) {
        currentPage.value++;
        pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }

    void goToPreviousPage() {
      if (currentPage.value > 0) {
        currentPage.value--;
        pageController.previousPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }

    void goToPage(int pageIndex) {
      currentPage.value = pageIndex;
      pageController.animateToPage(
        pageIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close),
        ),
        title: Text(
          pages[currentPage.value],
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          if (currentPage.value == pages.length - 1)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: FilledButton(
                onPressed: () => _publishListing(context),
                style: FilledButton.styleFrom(
                  backgroundColor: context.colorScheme.primary,
                  foregroundColor: context.colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                ),
                child: const Text('Publish'),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          // Progress Indicator
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      'Step ${currentPage.value + 1} of ${pages.length}',
                      style: context.textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${((currentPage.value + 1) / pages.length * 100).round()}% Complete',
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                gap8,
                LinearProgressIndicator(
                  value: (currentPage.value + 1) / pages.length,
                  backgroundColor: Colors.grey[200],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    context.colorScheme.primary,
                  ),
                ),

                // Page indicators
              ],
            ),
          ),

          // Page Content
          Expanded(
            child: PageView(
              controller: pageController,
              onPageChanged: (index) => currentPage.value = index,
              children: [
                // Page 1: Category Selection
                _CategorySelectionPage(
                  selectedCategory: selectedCategory,
                  onNext: goToNextPage,
                ),

                // Page 2: Basic Details
                _BasicDetailsPage(
                  titleController: titleController,
                  descriptionController: descriptionController,
                  locationController: locationController,
                  onNext: goToNextPage,
                  onBack: goToPreviousPage,
                ),

                // Page 3: Media & Pricing
                _MediaPricingPage(
                  selectedMedia: selectedMedia,
                  priceController: priceController,
                  isFree: isFree,
                  onNext: goToNextPage,
                  onBack: goToPreviousPage,
                ),

                // Page 4: Review & Publish
                _ReviewPage(
                  selectedCategory: selectedCategory.value,
                  title: titleController.text,
                  description: descriptionController.text,
                  location: locationController.text,
                  selectedMedia: selectedMedia.value,
                  price: isFree.value
                      ? null
                      : double.tryParse(priceController.text),
                  isFree: isFree.value,
                  isPublic: isPublic.value,
                  onBack: goToPreviousPage,
                  onPublish: () => _publishListing(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _publishListing(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Listing published successfully!'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.of(context).pop();
  }
}

// Page 1: Category Selection
class _CategorySelectionPage extends StatelessWidget {
  const _CategorySelectionPage({
    required this.selectedCategory,
    required this.onNext,
  });

  final ValueNotifier<String?> selectedCategory;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What are you listing?',
            style: context.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          gap8,
          Text(
            'Choose the category that best describes your listing',
            style: context.textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          gap24,

          _CategorySelection(
            selectedCategory: selectedCategory.value,
            onCategorySelected: (category) {
              selectedCategory.value = category;
            },
          ),

          gap16,
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: selectedCategory.value != null ? onNext : null,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Continue'),
            ),
          ),
        ],
      ),
    );
  }
}

// Page 2: Basic Details
class _BasicDetailsPage extends StatelessWidget {
  const _BasicDetailsPage({
    required this.titleController,
    required this.descriptionController,
    required this.locationController,
    required this.onNext,
    required this.onBack,
  });

  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final TextEditingController locationController;
  final VoidCallback onNext;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tell us about it',
            style: context.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          gap8,
          Text(
            'Provide the essential details for your listing',
            style: context.textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          gap24,

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextFieldWidget(
                    textEditingController: titleController,
                    labelText: 'Title *',
                    hintText: 'Give your listing a catchy title',
                    maxLength: 100,
                  ),
                  gap20,

                  TextFieldWidget(
                    textEditingController: descriptionController,
                    labelText: 'Description *',
                    hintText: 'Describe your listing in detail...',
                    maxLine: 4,
                    maxLength: 500,
                  ),
                  gap20,

                  TextFieldWidget(
                    textEditingController: locationController,
                    labelText: 'Location',
                    hintText: 'Where is this available?',
                    prefixIcon: HugeIcons.strokeRoundedLocation01,
                  ),
                ],
              ),
            ),
          ),

          gap16,
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onBack,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Back'),
                ),
              ),
              gap12,
              Expanded(
                child: FilledButton(
                  onPressed: onNext,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Continue'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Page 3: Media & Pricing
class _MediaPricingPage extends StatelessWidget {
  const _MediaPricingPage({
    required this.selectedMedia,
    required this.priceController,
    required this.isFree,
    required this.onNext,
    required this.onBack,
  });

  final ValueNotifier<List<String>> selectedMedia;
  final TextEditingController priceController;
  final ValueNotifier<bool> isFree;
  final VoidCallback onNext;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Add photos and set price',
            style: context.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          gap8,
          Text(
            'Make your listing stand out with great photos and pricing',
            style: context.textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          gap24,

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Media Upload Section
                  Text(
                    'Photos & Videos',
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  gap12,
                  _MediaUploadSection(
                    selectedMedia: selectedMedia.value,
                    onMediaAdded: (media) {
                      selectedMedia.value = [...selectedMedia.value, media];
                    },
                    onMediaRemoved: (media) {
                      selectedMedia.value = selectedMedia.value
                          .where((m) => m != media)
                          .toList();
                    },
                  ),

                  gap32,

                  // Pricing Section
                  Text(
                    'Pricing',
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  gap12,

                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('This is free'),
                    subtitle: const Text(
                      'Perfect for sharing, helping, or promoting',
                    ),
                    value: isFree.value,
                    onChanged: (value) {
                      isFree.value = value ?? false;
                      if (value == true) {
                        priceController.clear();
                      }
                    },
                  ),

                  if (!isFree.value) ...[
                    gap16,
                    TextFieldWidget(
                      textEditingController: priceController,
                      labelText: 'Price',
                      hintText: '0.00',
                      prefix: const Text(r'$ '),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),

          gap16,
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onBack,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Back'),
                ),
              ),
              gap12,
              Expanded(
                child: FilledButton(
                  onPressed: onNext,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Continue'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Page 4: Review & Publish
class _ReviewPage extends StatelessWidget {
  const _ReviewPage({
    required this.selectedCategory,
    required this.title,
    required this.description,
    required this.location,
    required this.selectedMedia,
    required this.price,
    required this.isFree,
    required this.isPublic,
    required this.onBack,
    required this.onPublish,
  });

  final String? selectedCategory;
  final String title;
  final String description;
  final String location;
  final List<String> selectedMedia;
  final double? price;
  final bool isFree;
  final bool isPublic;
  final VoidCallback onBack;
  final VoidCallback onPublish;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Review your listing',
            style: context.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          gap8,
          Text(
            'Make sure everything looks good before publishing',
            style: context.textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          gap24,

          Expanded(
            child: SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category
                    if (selectedCategory != null) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: context.colorScheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          selectedCategory!,
                          style: TextStyle(
                            fontSize: 12,
                            color: context.colorScheme.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      gap16,
                    ],

                    // Title
                    Text(
                      title.isNotEmpty ? title : 'No title',
                      style: context.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    gap8,

                    // Description
                    Text(
                      description.isNotEmpty ? description : 'No description',
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[700],
                        height: 1.4,
                      ),
                    ),
                    gap16,

                    // Location
                    if (location.isNotEmpty) ...[
                      Row(
                        children: [
                          Icon(
                            HugeIcons.strokeRoundedLocation01,
                            size: 16,
                            color: Colors.grey[500],
                          ),
                          gap8,
                          Text(
                            location,
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      gap16,
                    ],

                    // Media Preview
                    if (selectedMedia.isNotEmpty) ...[
                      Text(
                        'Media (${selectedMedia.length})',
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      gap8,
                      SizedBox(
                        height: 80,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: selectedMedia.length,
                          separatorBuilder: (context, index) => gap8,
                          itemBuilder: (context, index) {
                            final media = selectedMedia[index];
                            return Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: media.startsWith('http')
                                    ? Image.network(media, fit: BoxFit.cover)
                                    : Icon(
                                        HugeIcons.strokeRoundedImage01,
                                        color: Colors.grey[400],
                                      ),
                              ),
                            );
                          },
                        ),
                      ),
                      gap16,
                    ],

                    // Price
                    Row(
                      children: [
                        Text(
                          'Price: ',
                          style: context.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (isFree)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.green[100],
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              'FREE',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.green[700],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )
                        else if (price != null)
                          Text(
                            '\$${price!.toStringAsFixed(2)}',
                            style: context.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: Colors.green[600],
                            ),
                          )
                        else
                          Text(
                            'Not set',
                            style: TextStyle(color: Colors.grey[500]),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          gap16,
          // AI Suggestions
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  context.colorScheme.primary.withOpacity(0.1),
                  context.colorScheme.primary.withOpacity(0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: context.colorScheme.primary.withOpacity(0.2),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  HugeIcons.strokeRoundedSparkles,
                  color: context.colorScheme.primary,
                  size: 20,
                ),
                gap12,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AI Optimization Available',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: context.colorScheme.primary,
                        ),
                      ),
                      Text(
                        'Get suggestions to improve your listing',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => _showAISuggestions(context),
                  child: const Text('View'),
                ),
              ],
            ),
          ),

          gap16,
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onBack,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Back'),
                ),
              ),
              gap12,
              Expanded(
                child: FilledButton(
                  onPressed: onPublish,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Publish Listing'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showAISuggestions(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => const _AISuggestionsSheet(),
    );
  }
}

class _CategorySelection extends StatelessWidget {
  const _CategorySelection({
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final String? selectedCategory;
  final Function(String) onCategorySelected;

  @override
  Widget build(BuildContext context) {
    final categories = [
      const CategoryItem(
        title: 'Sell a Product',
        description: 'Physical or digital products',
        icon: HugeIcons.strokeRoundedFile01,
        color: Color(0xFF2196F3),
      ),
      const CategoryItem(
        title: 'Offer a Service',
        description: 'Professional services & skills',
        icon: HugeIcons.strokeRoundedUserMultiple02,
        color: Color(0xFF4CAF50),
      ),
      const CategoryItem(
        title: 'Post a Job',
        description: 'Hire someone for a position',
        icon: HugeIcons.strokeRoundedBriefcase01,
        color: Color(0xFF9C27B0),
      ),
      const CategoryItem(
        title: 'List a Property',
        description: 'Real estate & rentals',
        icon: HugeIcons.strokeRoundedHome01,
        color: Color(0xFFFF9800),
      ),
      const CategoryItem(
        title: 'Host an Event',
        description: 'Workshops, meetups & events',
        icon: HugeIcons.strokeRoundedCalendar03,
        color: Color(0xFFE91E63),
      ),
      const CategoryItem(
        title: 'Share Expertise',
        description: 'Consulting & knowledge sharing',
        icon: HugeIcons.strokeRoundedSparkles,
        color: Color(0xFF00BCD4),
      ),
      const CategoryItem(
        title: 'Promote a Gig',
        description: 'Freelance work & projects',
        icon: HugeIcons.strokeRoundedMegaphone02,
        color: Color(0xFFFF5722),
      ),
      const CategoryItem(
        title: 'Share a Skill',
        description: 'Teach others what you know',
        icon: HugeIcons.strokeRoundedAiBeautify,
        color: Color(0xFF795548),
      ),
      const CategoryItem(
        title: 'Offer Help',
        description: 'Community support & assistance',
        icon: HugeIcons.strokeRoundedHelpCircle,
        color: Color(0xFF607D8B),
      ),
      const CategoryItem(
        title: 'Sell my used stuff',
        description: 'Vehicles, furniture, appliances',
        icon: HugeIcons.strokeRoundedRefresh,
        color: Color(0xFF8BC34A),
      ),
      const CategoryItem(
        title: 'Rent my',
        description: 'Short-term rentals & sharing',
        icon: HugeIcons.strokeRoundedTime04,
        color: Color(0xFF3F51B5),
      ),
      const CategoryItem(
        title: 'Other',
        description: 'Something else entirely',
        icon: HugeIcons.strokeRoundedMore01,
        color: Color(0xFF9E9E9E),
      ),
      const CategoryItem(
        title: 'Random',
        description: 'Surprise us!',
        icon: HugeIcons.strokeRoundedSparkles,
        color: Color(0xFFFFC107),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.1,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        final isSelected = selectedCategory == category.title;

        return InkWell(
          onTap: () => onCategorySelected(category.title),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: isSelected
                    ? context.colorScheme.primary
                    : Colors.grey[300]!,
                width: isSelected ? 2 : 1,
              ),
              borderRadius: BorderRadius.circular(12),
              color: isSelected
                  ? context.colorScheme.primary.withOpacity(0.05)
                  : Colors.white,
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: category.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    category.icon,
                    color: category.color,
                    size: 24,
                  ),
                ),
                gap12,
                Text(
                  category.title,
                  style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isSelected
                        ? context.colorScheme.primary
                        : Colors.black87,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                gap4,
                Text(
                  category.description,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class CategoryItem {
  const CategoryItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    this.image = '',
  });

  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String image;
}

class _MediaUploadSection extends StatelessWidget {
  const _MediaUploadSection({
    required this.selectedMedia,
    required this.onMediaAdded,
    required this.onMediaRemoved,
  });

  final List<String> selectedMedia;
  final Function(String) onMediaAdded;
  final Function(String) onMediaRemoved;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Upload Options
        Row(
          children: [
            Expanded(
              child: _UploadOption(
                icon: HugeIcons.strokeRoundedImage01,
                label: 'Photo',
                color: const Color(0xFF4CAF50),
                onTap: () => _handleImageUpload(context),
              ),
            ),
            gap12,
            Expanded(
              child: _UploadOption(
                icon: HugeIcons.strokeRoundedVideo01,
                label: 'Video',
                color: const Color(0xFF2196F3),
                onTap: () => _handleVideoUpload(context),
              ),
            ),
          ],
        ),

        // Selected Media Preview
        if (selectedMedia.isNotEmpty) ...[
          gap16,
          SizedBox(
            height: 80,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: selectedMedia.length,
              separatorBuilder: (context, index) => gap8,
              itemBuilder: (context, index) {
                final media = selectedMedia[index];
                return Stack(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: media.startsWith('http')
                            ? Image.network(media, fit: BoxFit.cover)
                            : Icon(
                                HugeIcons.strokeRoundedImage01,
                                color: Colors.grey[400],
                              ),
                      ),
                    ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: InkWell(
                        onTap: () => onMediaRemoved(media),
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],

        gap16,

        // Tips
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue[50],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.blue[200]!),
          ),
          child: Row(
            children: [
              Icon(
                HugeIcons.strokeRoundedInformationCircle,
                size: 16,
                color: Colors.blue[700],
              ),
              gap8,
              Expanded(
                child: Text(
                  'High-quality images get 40% more engagement',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.blue[700],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _handleImageUpload(BuildContext context) {
    // Mock image upload
    final newImage =
        'https://picsum.photos/300/200?random=${DateTime.now().millisecondsSinceEpoch}';
    onMediaAdded(newImage);
  }

  void _handleVideoUpload(BuildContext context) {
    // Mock video upload
    final newVideo = 'video_${DateTime.now().millisecondsSinceEpoch}.mp4';
    onMediaAdded(newVideo);
  }
}

class _UploadOption extends StatelessWidget {
  const _UploadOption({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: color,
                size: 24,
              ),
            ),
            gap8,
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AISuggestionsSheet extends StatelessWidget {
  const _AISuggestionsSheet();

  @override
  Widget build(BuildContext context) {
    final suggestions = [
      const _AISuggestion(
        type: 'Title Optimization',
        current: 'AI Chatbot Development',
        suggested:
            'Professional AI Chatbot Development Service - Custom Solutions',
        impact: '+40% more views',
        icon: HugeIcons.strokeRoundedEdit02,
      ),
      const _AISuggestion(
        type: 'Description Enhancement',
        current: 'I build chatbots...',
        suggested:
            'Transform your customer service with custom AI chatbots. 5+ years experience, 100+ happy clients.',
        impact: '+60% engagement',
        icon: HugeIcons.strokeRoundedNote,
      ),
      const _AISuggestion(
        type: 'Pricing Strategy',
        current: r'$500',
        suggested: r'$750 (Market average: $800)',
        impact: '+25% profit',
        icon: HugeIcons.strokeRoundedDatabase01,
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                HugeIcons.strokeRoundedSparkles,
                color: context.colorScheme.primary,
              ),
              gap8,
              Text(
                'AI Suggestions',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          gap8,
          Text(
            'Based on successful listings in your category',
            style: context.textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          gap20,

          Expanded(
            child: ListView.separated(
              itemCount: suggestions.length,
              separatorBuilder: (context, index) => gap16,
              itemBuilder: (context, index) {
                final suggestion = suggestions[index];
                return _SuggestionCard(suggestion: suggestion);
              },
            ),
          ),

          gap20,
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Apply Selected Suggestions'),
            ),
          ),
        ],
      ),
    );
  }
}

class _AISuggestion {
  const _AISuggestion({
    required this.type,
    required this.current,
    required this.suggested,
    required this.impact,
    required this.icon,
  });

  final String type;
  final String current;
  final String suggested;
  final String impact;
  final IconData icon;
}

class _SuggestionCard extends StatefulWidget {
  const _SuggestionCard({required this.suggestion});

  final _AISuggestion suggestion;

  @override
  State<_SuggestionCard> createState() => _SuggestionCardState();
}

class _SuggestionCardState extends State<_SuggestionCard> {
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected ? context.colorScheme.primary : Colors.grey[300]!,
        ),
        borderRadius: BorderRadius.circular(12),
        color: isSelected
            ? context.colorScheme.primary.withOpacity(0.05)
            : Colors.white,
      ),
      child: Column(
        children: [
          ListTile(
            leading: Icon(
              widget.suggestion.icon,
              color: context.colorScheme.primary,
            ),
            title: Text(
              widget.suggestion.type,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(widget.suggestion.impact),
            trailing: Checkbox(
              value: isSelected,
              onChanged: (value) => setState(() => isSelected = value ?? false),
            ),
          ),
          if (isSelected) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Current:',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[700],
                    ),
                  ),
                  gap4,
                  Text(
                    widget.suggestion.current,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  gap12,
                  Text(
                    'Suggested:',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: context.colorScheme.primary,
                    ),
                  ),
                  gap4,
                  Text(
                    widget.suggestion.suggested,
                    style: TextStyle(color: Colors.grey[800]),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
