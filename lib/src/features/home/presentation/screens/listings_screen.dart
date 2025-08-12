import '../../../../../common_libs.dart';
import 'create_listing_screen.dart';

class ListingsScreen extends HookConsumerWidget {
  const ListingsScreen({super.key});

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              shape: BoxShape.circle,
            ),
            child: Icon(
              HugeIcons.strokeRoundedFile01,
              size: 48,
              color: Colors.grey[400],
            ),
          ),
          gap24,
          Text(
            'No listings found',
            style: context.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          gap8,
          Text(
            'Create your first listing to get started',
            style: context.textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          gap24,
          FilledButton.icon(
            onPressed: () => _navigateToCreateListing(context),
            icon: const Icon(HugeIcons.strokeRoundedAdd01),
            label: const Text('Create Listing'),
          ),
        ],
      ),
    );
  }

  void _navigateToCreateListing(BuildContext context) {
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (context) => const CreateListingScreen(),
      ),
    );
  }

  void _showFilterOptions(
    BuildContext context,
    ValueNotifier<String?> selectedCategory,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _FilterSheet(
        selectedCategory: selectedCategory.value,
        onCategorySelected: (category) {
          Navigator.of(context).pop();
          // Small delay to prevent scroll interference
          Future.microtask(() {
            selectedCategory.value = category;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchController = useTextEditingController();
    final selectedCategory = useState<String?>(null);

    // Mock listings data
    final listings = [
      _ListingItem(
        id: '1',
        title: 'AI Chatbot Development Service',
        description: 'Professional AI chatbot development for businesses',
        category: 'Offer a Service',
        price: 500,
        imageUrl: 'https://picsum.photos/300/200?random=1',
        isPromoted: false,
        location: 'Remote',
        postedBy: 'John Doe',
        postedDate: DateTime.now().subtract(const Duration(days: 2)),
        views: 124,
        interactions: 8,
        unansweredQuestions: 3,
        isActive: true,
        hasImage: true,
      ),
      _ListingItem(
        id: '2',
        title: 'MacBook Pro 16" M2 Max',
        description:
            'Excellent condition, barely used. Perfect for developers.',
        category: 'Sell my used stuff',
        price: 2500,
        imageUrl: 'https://picsum.photos/300/200?random=2',
        isPromoted: false,
        location: 'San Francisco, CA',
        postedBy: 'Sarah Wilson',
        postedDate: DateTime.now().subtract(const Duration(hours: 5)),
        views: 89,
        interactions: 15,
        unansweredQuestions: 1,
        isActive: true,
        hasImage: true,
      ),
      _ListingItem(
        id: '3',
        title: 'React Development Workshop',
        description: 'Learn modern React development with hooks and context',
        category: 'Host an Event',
        price: 99,
        isPromoted: false,
        location: 'Online',
        postedBy: 'Tech Academy',
        postedDate: DateTime.now().subtract(const Duration(days: 1)),
        views: 203,
        interactions: 42,
        unansweredQuestions: 0,
        isActive: true,
        hasImage: false,
      ),
      _ListingItem(
        id: '4',
        title: 'Frontend Developer Position',
        description: 'Join our team as a Senior Frontend Developer',
        category: 'Post a Job',
        isPromoted: false,
        location: 'New York, NY',
        postedBy: 'TechCorp Inc',
        postedDate: DateTime.now().subtract(const Duration(days: 3)),
        views: 67,
        interactions: 23,
        unansweredQuestions: 5,
        isActive: false,
        hasImage: false,
      ),
      _ListingItem(
        id: '5',
        title: 'Photography Services',
        description: 'Professional photography for events and portraits',
        category: 'Share Expertise',
        price: 150,
        imageUrl: 'https://picsum.photos/300/200?random=5',
        isPromoted: false,
        location: 'Los Angeles, CA',
        postedBy: 'Mike Photography',
        postedDate: DateTime.now().subtract(const Duration(hours: 12)),
        views: 156,
        interactions: 31,
        unansweredQuestions: 2,
        isActive: true,
        hasImage: true,
      ),
    ];

    final filteredListings = selectedCategory.value == null
        ? listings
        : listings.where((l) => l.category == selectedCategory.value).toList();

    return Scaffold(
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Search Bar
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: searchController,
                        decoration: InputDecoration(
                          hintText: 'Search your listings...',
                          prefixIcon: const Icon(
                            HugeIcons.strokeRoundedSearch01,
                          ),
                          suffixIcon: searchController.text.isNotEmpty
                              ? IconButton(
                                  onPressed: searchController.clear,
                                  icon: const Icon(Icons.clear),
                                )
                              : null,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () =>
                          _showFilterOptions(context, selectedCategory),
                      icon: const Icon(HugeIcons.strokeRoundedFilterHorizontal),
                    ),
                  ],
                ),
                gap16,

                // Create New Listing Button
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => _navigateToCreateListing(context),
                    icon: const Icon(HugeIcons.strokeRoundedAdd01),
                    label: const Text('Create New Listing'),
                    style: FilledButton.styleFrom(
                      backgroundColor: context.colorScheme.primary,
                      foregroundColor: context.colorScheme.onPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Active Filter Indicator
          if (selectedCategory.value != null)
            Container(
              width: double.infinity,
              color: context.colorScheme.primary.withOpacity(0.1),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Text(
                    'Filtered by: ${selectedCategory.value}',
                    style: TextStyle(
                      color: context.colorScheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () => selectedCategory.value = null,
                    child: const Text('Clear'),
                  ),
                ],
              ),
            ),

          // Listings Grid
          Expanded(
            child: filteredListings.isEmpty
                ? _buildEmptyState(context)
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredListings.length,
                    separatorBuilder: (context, index) => gap12,
                    itemBuilder: (context, index) {
                      final listing = filteredListings[index];
                      return _ListingCard(listing: listing);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _ListingItem {
  const _ListingItem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.isPromoted,
    required this.location,
    required this.postedBy,
    required this.postedDate,
    required this.views,
    required this.interactions,
    required this.unansweredQuestions,
    required this.isActive,
    required this.hasImage,
    this.imageUrl,
    this.price,
  });

  final String category;
  final String description;
  final bool hasImage;
  final String id;
  final String? imageUrl;
  final int interactions;
  final bool isActive;
  final bool isPromoted;
  final String location;
  final String postedBy;
  final DateTime postedDate;
  final double? price;
  final String title;
  final int unansweredQuestions;
  final int views;

  String get shareLink => 'https://ziif.app/listing/$id';
}

class _ListingCard extends StatelessWidget {
  const _ListingCard({required this.listing});

  final _ListingItem listing;

  void _handleMenuAction(
    BuildContext context,
    String action,
    _ListingItem listing,
  ) {
    switch (action) {
      case 'edit':
        // Handle edit
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Edit listing')),
        );
      case 'activate':
      case 'deactivate':
        // Handle activation toggle
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              action == 'activate'
                  ? 'Listing activated'
                  : 'Listing deactivated',
            ),
          ),
        );
      case 'promote':
        // Handle promotion
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Promote listing')),
        );
      case 'duplicate':
        // Handle duplication
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Listing duplicated')),
        );
      case 'analytics':
        // Handle analytics
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('View analytics')),
        );
      case 'delete':
        // Handle delete with confirmation
        _showDeleteConfirmation(context, listing);
    }
  }

  void _showDeleteConfirmation(BuildContext context, _ListingItem listing) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Listing'),
        content: Text('Are you sure you want to delete "${listing.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Listing deleted')),
              );
            },
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _copyToClipboard(BuildContext context, String link) {
    // Copy to clipboard logic here
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Link copied to clipboard'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  String _formatDetailedDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 0) {
      return 'Posted ${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return 'Posted ${difference.inHours}h ago';
    } else {
      return 'Posted ${difference.inMinutes}m ago';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
        border: listing.isPromoted
            ? Border.all(color: Colors.amber, width: 2)
            : listing.isActive
            ? null
            : Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        children: [
          // Main content row with image and details
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left side image (if has image)
              if (listing.hasImage && listing.imageUrl != null)
                Container(
                  width: 80,
                  height: 80,
                  margin: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          listing.imageUrl!,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 80,
                              height: 80,
                              color: Colors.grey[200],
                              child: Icon(
                                HugeIcons.strokeRoundedImage01,
                                size: 24,
                                color: Colors.grey[400],
                              ),
                            );
                          },
                        ),
                      ),
                      if (listing.isPromoted)
                        Positioned(
                          top: 4,
                          left: 4,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.amber,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Icon(
                              HugeIcons.strokeRoundedStar,
                              size: 8,
                              color: Colors.white,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

              // Content column with title, description, price
              Expanded(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    listing.hasImage ? 0 : 16,
                    12,
                    12,
                    12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Category badge
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: listing.isActive
                                  ? context.colorScheme.primary.withOpacity(0.1)
                                  : Colors.grey[200],
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              listing.category,
                              style: TextStyle(
                                fontSize: 10,
                                color: listing.isActive
                                    ? context.colorScheme.primary
                                    : Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const Spacer(),
                          if (!listing.isActive)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.orange[100],
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'INACTIVE',
                                style: TextStyle(
                                  fontSize: 8,
                                  color: Colors.orange[700],
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                        ],
                      ),
                      gap8,

                      // Title
                      Text(
                        listing.title,
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: listing.isActive ? null : Colors.grey[600],
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      gap4,

                      // Description
                      Text(
                        listing.description,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: listing.isActive
                              ? Colors.grey[600]
                              : Colors.grey[500],
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      gap8,

                      // Price
                      Row(
                        children: [
                          if (listing.price != null)
                            Text(
                              '\$${listing.price!.toStringAsFixed(0)}',
                              style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: listing.isActive
                                    ? Colors.green[600]
                                    : Colors.grey[500],
                              ),
                            )
                          else
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: listing.isActive
                                    ? Colors.green[100]
                                    : Colors.grey[200],
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                'FREE',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: listing.isActive
                                      ? Colors.green[700]
                                      : Colors.grey[600],
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                        ],
                      ),

                      // Date and Location
                      gap8,
                      Row(
                        children: [
                          Icon(
                            HugeIcons.strokeRoundedCalendar03,
                            size: 12,
                            color: Colors.grey[500],
                          ),
                          gap4,
                          Text(
                            _formatDetailedDate(listing.postedDate),
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                            ),
                          ),
                          gap8,
                          Icon(
                            HugeIcons.strokeRoundedLocation01,
                            size: 12,
                            color: Colors.grey[500],
                          ),
                          gap4,
                          Expanded(
                            child: Text(
                              listing.location,
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey[600],
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Bottom section with insights, share, and menu
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              children: [
                // Insights Row
                Row(
                  children: [
                    _InsightItem(
                      icon: HugeIcons.strokeRoundedEye,
                      label: 'Views',
                      value: listing.views.toString(),
                    ),
                    gap16,
                    _InsightItem(
                      icon: HugeIcons.strokeRoundedCursor02,
                      label: 'Interactions',
                      value: listing.interactions.toString(),
                    ),
                    gap16,
                    if (listing.unansweredQuestions > 0)
                      _InsightItem(
                        icon: HugeIcons.strokeRoundedHelpCircle,
                        label: 'Questions',
                        value: listing.unansweredQuestions.toString(),
                        isAlert: true,
                      ),
                    const Spacer(),
                    PopupMenuButton<String>(
                      icon: Icon(
                        HugeIcons.strokeRoundedMoreVertical,
                        size: 20,
                        color: Colors.grey[600],
                      ),
                      onSelected: (value) =>
                          _handleMenuAction(context, value, listing),
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'edit',
                          child: Row(
                            children: [
                              Icon(HugeIcons.strokeRoundedEdit02, size: 16),
                              gap8,
                              Text('Edit'),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: listing.isActive ? 'deactivate' : 'activate',
                          child: Row(
                            children: [
                              Icon(
                                listing.isActive
                                    ? HugeIcons.strokeRoundedPause
                                    : HugeIcons.strokeRoundedPlay,
                                size: 16,
                              ),
                              gap8,
                              Text(
                                listing.isActive ? 'Make Inactive' : 'Activate',
                              ),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'promote',
                          child: Row(
                            children: [
                              Icon(HugeIcons.strokeRoundedStar, size: 16),
                              gap8,
                              Text('Promote'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'duplicate',
                          child: Row(
                            children: [
                              Icon(HugeIcons.strokeRoundedCopy01, size: 16),
                              gap8,
                              Text('Duplicate'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'analytics',
                          child: Row(
                            children: [
                              Icon(
                                HugeIcons.strokeRoundedAnalytics01,
                                size: 16,
                              ),
                              gap8,
                              Text('View Analytics'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              Icon(
                                HugeIcons.strokeRoundedDelete02,
                                size: 16,
                                color: Colors.red,
                              ),
                              gap8,
                              Text(
                                'Delete',
                                style: TextStyle(color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                gap12,

                // Copy Link Row
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        HugeIcons.strokeRoundedLink01,
                        size: 14,
                        color: Colors.grey[600],
                      ),
                      gap8,
                      Expanded(
                        child: Text(
                          listing.shareLink,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[600],
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      gap8,
                      GestureDetector(
                        onTap: () =>
                            _copyToClipboard(context, listing.shareLink),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: context.colorScheme.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Copy',
                            style: TextStyle(
                              fontSize: 10,
                              color: context.colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InsightItem extends StatelessWidget {
  const _InsightItem({
    required this.icon,
    required this.label,
    required this.value,
    this.isAlert = false,
  });

  final IconData icon;
  final bool isAlert;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 12,
          color: isAlert ? Colors.orange[600] : Colors.grey[500],
        ),
        gap4,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isAlert ? Colors.orange[600] : Colors.grey[700],
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 9,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _FilterSheet extends StatelessWidget {
  const _FilterSheet({
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final Function(String?) onCategorySelected;
  final String? selectedCategory;

  @override
  Widget build(BuildContext context) {
    final categories = [
      'Sell a Product',
      'Offer a Service',
      'Post a Job',
      'List a Property',
      'Host an Event',
      'Share Expertise',
      'Promote a Gig',
      'Share a Skill',
      'Offer Help',
      'Sell my used stuff',
      'Rent my',
      'Other',
      'Random',
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Filter by Category',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              if (selectedCategory != null)
                TextButton(
                  onPressed: () => onCategorySelected(null),
                  child: const Text('Clear All'),
                ),
            ],
          ),
          gap16,

          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = selectedCategory == category;

                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(category),
                  trailing: isSelected
                      ? Icon(
                          Icons.check_circle,
                          color: context.colorScheme.primary,
                        )
                      : null,
                  onTap: () => onCategorySelected(
                    isSelected ? null : category,
                  ),
                );
              },
            ),
          ),
          gap16,
        ],
      ),
    );
  }
}
