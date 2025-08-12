import '../../../../../common_libs.dart';

class ExpertProfileScreen extends HookWidget {
  const ExpertProfileScreen({super.key});

  Widget _buildSkillsSection(BuildContext context) {
    final skills = [
      'Flutter',
      'Dart',
      'Firebase',
      'Node.js',
      'React',
      'Next.js',
      'UI/UX Design',
    ];

    return Wrap(
      spacing: 8,
      children: skills
          .map(
            (skill) => Chip(
              padding: EdgeInsets.zero,
              label: Text(skill),
              visualDensity: VisualDensity.compact,
              shape: RoundedSuperellipseBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildMyServicesTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Services I Offer',
            style: context.textTheme.titleMedium!.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          gap16,
          _buildServiceCard(
            context,
            'Flutter App Development',
            'Complete mobile app development with clean UI and robust code',
            r'Starting from $500',
            HugeIcons.strokeRoundedSmartPhone01,
          ),
          gap12,
          _buildServiceCard(
            context,
            'UI/UX Design',
            'Modern and intuitive app designs that users love',
            r'Starting from $200',
            HugeIcons.strokeRoundedSparkles,
          ),
          gap12,
          _buildServiceCard(
            context,
            'Code Review & Consulting',
            'Expert review of your Flutter code and architecture',
            r'Starting from $100',
            HugeIcons.strokeRoundedSearch01,
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(
    BuildContext context,
    String title,
    String description,
    String price,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: context.colorScheme.surface,
        border: Border.all(
          color: context.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: context.colorScheme.primary.withValues(alpha: 0.1),
            ),
            child: Icon(
              icon,
              color: context.colorScheme.primary,
              size: 24,
            ),
          ),
          gap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.textTheme.titleSmall!.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                gap4,
                Text(
                  description,
                  style: context.textTheme.bodySmall,
                ),
                gap8,
                Text(
                  price,
                  style: context.textTheme.bodyMedium!.copyWith(
                    color: context.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          PopupMenuButton(
            itemBuilder: (context) => <PopupMenuEntry<void>>[
              PopupMenuItem(
                onTap: () {},
                child: const Row(
                  children: [
                    Icon(HugeIcons.strokeRoundedCopy01, size: 16),
                    gap8,
                    Text('Copy link'),
                  ],
                ),
              ),
              PopupMenuItem(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TrainingScreen(),
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(
                      HugeIcons.strokeRoundedAiBeautify,
                      size: 16,
                    ),
                    gap8,
                    Text('Train AI'),
                  ],
                ),
              ),
              PopupMenuItem(
                onTap: () {},
                child: const Row(
                  children: [
                    Icon(HugeIcons.strokeRoundedHelpCircle, size: 16),
                    gap8,
                    Text('Unanswered questions'),
                  ],
                ),
              ),
              PopupMenuItem(
                onTap: () {},
                child: const Row(
                  children: [
                    Icon(HugeIcons.strokeRoundedDelete01, size: 16),
                    gap8,
                    Text('Delete'),
                  ],
                ),
              ),
              PopupMenuItem(
                onTap: () {},
                child: const Row(
                  children: [
                    Icon(HugeIcons.strokeRoundedPen01, size: 16),
                    gap8,
                    Text('Edit'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAboutMeTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About Me',
            style: context.textTheme.titleMedium!.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          gap16,
          Text(
            "I'm a passionate Flutter developer with 4+ years of experience building beautiful and functional mobile applications. I specialize in creating clean, maintainable code and stunning user interfaces.",
            style: context.textTheme.bodyMedium,
          ),
          gap16,
          Text(
            'Experience',
            style: context.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          gap8,
          Text(
            '• 4+ years of Flutter development\n'
            '• 150+ successful projects completed\n'
            '• Expert in Dart, Firebase, and mobile architecture\n'
            '• UI/UX design and prototyping\n'
            '• Team collaboration and mentoring',
            style: context.textTheme.bodyMedium,
          ),
          gap16,
          Text(
            'Education',
            style: context.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          gap8,
          Text(
            "Bachelor's in Computer Science\n"
            'Certified Flutter Developer\n'
            'Google Developer Expert (GDE)',
            style: context.textTheme.bodyMedium,
          ),
          gap16,
          Text(
            'Achievements',
            style: context.textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          gap8,
          Text(
            '🏆 Top 1% Flutter developer on Upwork\n'
            '📱 Published 20+ apps on Play Store\n'
            '⭐ 4.9/5 average rating from clients\n'
            '🎯 100% project completion rate',
            style: context.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildPortfolioTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Portfolio',
            style: context.textTheme.titleMedium!.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          gap16,
          _buildPortfolioProject(
            context,
            'E-Commerce Mobile App',
            'A complete e-commerce solution with payment integration, user authentication, and real-time notifications.',
            ['Flutter', 'Firebase', 'Stripe', 'Push Notifications'],
            'https://images.unsplash.com/photo-1563013544-824ae1b704d3?w=300&h=200&fit=crop',
          ),
          gap16,
          _buildPortfolioProject(
            context,
            'Social Media Dashboard',
            'Analytics dashboard for social media managers with beautiful charts and real-time data.',
            ['Flutter', 'REST API', 'Charts', 'Authentication'],
            'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=300&h=200&fit=crop',
          ),
          gap16,
          _buildPortfolioProject(
            context,
            'Food Delivery App',
            'Full-featured food delivery app with GPS tracking, payment gateway, and order management.',
            ['Flutter', 'Google Maps', 'Payment Gateway', 'Real-time'],
            'https://images.unsplash.com/photo-1565299624946-b28f40a0ca4b?w=300&h=200&fit=crop',
          ),
          gap16,
          _buildPortfolioProject(
            context,
            'Fitness Tracking App',
            'Personal fitness tracker with workout plans, progress monitoring, and health insights.',
            ['Flutter', 'Health APIs', 'Charts', 'Local Storage'],
            'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=300&h=200&fit=crop',
          ),
          gap16,
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: ShapeDecoration(
              shape: RoundedSuperellipseBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: context.colorScheme.outline.withValues(alpha: 0.2),
                ),
              ),
              color: context.colorScheme.primaryContainer.withValues(
                alpha: 0.3,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  HugeIcons.strokeRoundedSparkles,
                  size: 32,
                  color: context.colorScheme.primary,
                ),
                gap8,
                Text(
                  'Want to see more?',
                  style: context.textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                gap4,
                Text(
                  "I have 20+ more projects in my portfolio. Let's discuss your project requirements!",
                  style: context.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                gap12,
                FilledButton(
                  onPressed: () {},
                  child: const Text('View Full Portfolio'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPortfolioProject(
    BuildContext context,
    String title,
    String description,
    List<String> technologies,
    String imageUrl,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: context.colorScheme.surface,
        border: Border.all(
          color: context.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRSuperellipse(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              imageUrl,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: context.colorScheme.surfaceVariant,
                  ),
                  child: Icon(
                    HugeIcons.strokeRoundedSmartPhone01,
                    size: 48,
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                );
              },
            ),
          ),
          gap12,
          Text(
            title,
            style: context.textTheme.titleMedium!.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          gap4,
          Text(
            description,
            style: context.textTheme.bodyMedium,
          ),
          gap12,
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: technologies.map((tech) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  color: context.colorScheme.primary.withValues(alpha: 0.1),
                ),
                child: Text(
                  tech,
                  style: context.textTheme.bodySmall!.copyWith(
                    color: context.colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      'My Services',
      'About Me',
      'Portfolio',
    ];
    final tabController = useTabController(initialLength: tabs.length);

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                pinned: true,
                floating: true,
                actions: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(HugeIcons.strokeRoundedShare08),
                  ),
                  gap12,
                ],
              ),
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRSuperellipse(
                        borderRadius: BorderRadius.circular(16),
                        clipBehavior: Clip.hardEdge,
                        child: Image.network(
                          'https://avatars.githubusercontent.com/u/62532648?v=4',
                          fit: BoxFit.cover,
                          width: 100,
                          height: 100,
                        ),
                      ),
                      gap12,
                      Row(
                        children: [
                          Text(
                            'Sinnoor C',
                            style: context.textTheme.titleLarge!.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          gap12,
                        ],
                      ),
                      gap4,
                      Text(
                        'Flutter Developer',
                        style: context.textTheme.bodyMedium,
                      ),
                      gap8,
                      _buildSkillsSection(context),
                      gap12,
                      Row(
                        children: [
                          const Row(
                            children: [
                              Icon(
                                HugeIcons.strokeRoundedBriefcase01,
                                color: Colors.green,
                                size: 18,
                              ),
                              gap8,
                              Text('4 years exp'),
                            ],
                          ),
                          gap8,
                          Container(
                            height: 16,
                            width: 1,
                            color: context.theme.dividerColor,
                          ),
                          gap8,
                          const Row(
                            children: [
                              Icon(
                                HugeIcons.strokeRoundedUserMultiple02,
                                color: Colors.blue,
                                size: 18,
                              ),
                              gap8,
                              Text('150+ clients'),
                            ],
                          ),
                          gap8,
                          Container(
                            height: 16,
                            width: 1,
                            color: context.theme.dividerColor,
                          ),
                          gap8,
                          const Row(
                            children: [
                              Icon(
                                HugeIcons.strokeRoundedInstagram,
                                color: Colors.redAccent,
                                size: 18,
                              ),
                              gap8,
                              Text('2k'),
                            ],
                          ),
                          gap8,
                          Container(
                            height: 16,
                            width: 1,
                            color: context.theme.dividerColor,
                          ),
                          gap8,
                          const Row(
                            children: [
                              Icon(
                                HugeIcons.strokeRoundedYoutube,
                                color: Colors.purple,
                                size: 18,
                              ),
                              gap8,
                              Text('10k'),
                            ],
                          ),
                        ],
                      ),
                      gap12,
                      const Row(
                        children: [
                          Icon(
                            HugeIcons.strokeRoundedMegaphone02,
                            color: Colors.deepOrange,
                            size: 18,
                          ),
                          gap8,
                          Text('Speaks English, Hindi, Malayalam'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: _StickyTabBarDelegate(
                  TabBar(
                    controller: tabController,
                    tabs: tabs.map((tab) => Tab(text: tab)).toList(),
                    labelStyle: context.textTheme.titleSmall!.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    unselectedLabelStyle: context.textTheme.titleSmall,
                    indicatorSize: TabBarIndicatorSize.tab,
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    // dividerHeight: 0,
                  ),
                ),
              ),
            ];
          },
          body: TabBarView(
            controller: tabController,
            children: [
              _buildMyServicesTab(context),
              _buildAboutMeTab(context),
              _buildPortfolioTab(context),
            ],
          ),
        ),
      ),
    );
  }
}

class _StickyTabBarDelegate extends SliverPersistentHeaderDelegate {
  const _StickyTabBarDelegate(this.tabBar);

  final TabBar tabBar;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return ColoredBox(
      color: context.colorScheme.surface,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(_StickyTabBarDelegate oldDelegate) {
    return tabBar != oldDelegate.tabBar;
  }
}

class TrainingScreen extends HookConsumerWidget {
  const TrainingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tabController = useTabController(initialLength: 3);
    final textController = useTextEditingController();
    final urlController = useTextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Train AI'),
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: AppConstants.kDefaultPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: context.colorScheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    HugeIcons.strokeRoundedAiBeautify,
                    color: context.colorScheme.primary,
                    size: 24,
                  ),
                ),
                gap16,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Add New Knowledge',
                        style: context.textTheme.titleLarge!.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      gap4,
                      Text(
                        'Train the AI with your expertise',
                        style: context.textTheme.bodyMedium!.copyWith(
                          color: context.colorScheme.onSurface.withValues(
                            alpha: 0.7,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            gap24,

            // Tab Selection
            Container(
              decoration: BoxDecoration(
                color: context.colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.3,
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: context.colorScheme.outline.withValues(alpha: 0.2),
                ),
              ),
              child: TabBar(
                controller: tabController,
                indicator: BoxDecoration(
                  color: context.colorScheme.surface,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: context.colorScheme.shadow.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                indicatorPadding: const EdgeInsets.all(4),
                labelColor: context.colorScheme.onSurface,
                unselectedLabelColor: context.colorScheme.onSurface.withValues(
                  alpha: 0.6,
                ),
                labelStyle: context.textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w500,
                ),
                dividerHeight: 0,
                indicatorSize: TabBarIndicatorSize.tab,
                tabs: const [
                  Tab(text: 'Text'),
                  Tab(text: 'Website'),
                  Tab(text: 'PDF'),
                ],
              ),
            ),
            gap20,

            // Tab Content
            SizedBox(
              height: 280,
              child: TabBarView(
                controller: tabController,
                children: [
                  // Plain Text Tab
                  _buildTextInputTab(context, textController),
                  // Website URL Tab
                  _buildUrlInputTab(context, urlController),
                  // PDF Tab (Coming Soon)
                  _buildPdfTab(context),
                ],
              ),
            ),
            gap24,

            // Train Button
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Training started!'),
                      backgroundColor: context.colorScheme.primary,
                    ),
                  );
                },
                icon: const Icon(HugeIcons.strokeRoundedAiBeautify),
                label: const Text('Train AI'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
            gap32,

            // Training History
            _buildTrainingHistory(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTextInputTab(
    BuildContext context,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Paste Content',
          style: context.textTheme.titleMedium!.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        gap12,
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceContainerHighest.withValues(
                alpha: 0.3,
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: context.colorScheme.outline.withValues(alpha: 0.2),
              ),
            ),
            child: TextField(
              controller: controller,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              style: context.textTheme.bodyMedium,
              decoration: InputDecoration(
                hintText:
                    'Paste any relevant text here. For example, product specifications, detailed descriptions, or answers to frequently asked questions.',
                hintStyle: context.textTheme.bodyMedium!.copyWith(
                  color: context.colorScheme.onSurface.withValues(alpha: 0.5),
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(16),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUrlInputTab(
    BuildContext context,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Website URL',
          style: context.textTheme.titleMedium!.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        gap12,
        Container(
          decoration: BoxDecoration(
            color: context.colorScheme.surfaceContainerHighest.withValues(
              alpha: 0.3,
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: context.colorScheme.outline.withValues(alpha: 0.2),
            ),
          ),
          child: TextField(
            controller: controller,
            style: context.textTheme.bodyMedium,
            decoration: InputDecoration(
              hintText: 'https://example.com',
              hintStyle: context.textTheme.bodyMedium!.copyWith(
                color: context.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
              prefixIcon: const Icon(HugeIcons.strokeRoundedGlobe),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
            ),
          ),
        ),
        gap16,
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: context.colorScheme.primaryContainer.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: context.colorScheme.outline.withValues(alpha: 0.1),
            ),
          ),
          child: Row(
            children: [
              Icon(
                HugeIcons.strokeRoundedInformationCircle,
                size: 16,
                color: context.colorScheme.primary,
              ),
              gap8,
              Expanded(
                child: Text(
                  'AI will extract content from this URL',
                  style: context.textTheme.bodySmall!.copyWith(
                    color: context.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPdfTab(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upload PDF',
          style: context.textTheme.titleMedium!.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        gap12,
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceContainerHighest.withValues(
                alpha: 0.3,
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: context.colorScheme.outline.withValues(alpha: 0.2),
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  // TODO: Implement PDF file picker
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text(
                        'PDF upload feature will be implemented',
                      ),
                      backgroundColor: context.colorScheme.primary,
                    ),
                  );
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: context.colorScheme.primary.withValues(
                          alpha: 0.1,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        HugeIcons.strokeRoundedCloudUpload,
                        size: 32,
                        color: context.colorScheme.primary,
                      ),
                    ),
                    gap16,
                    Text(
                      'Tap to upload PDF',
                      style: context.textTheme.titleSmall!.copyWith(
                        fontWeight: FontWeight.w600,
                        color: context.colorScheme.primary,
                      ),
                    ),
                    gap8,
                    Text(
                      'Select PDF files from your device',
                      style: context.textTheme.bodySmall!.copyWith(
                        color: context.colorScheme.onSurface.withValues(
                          alpha: 0.6,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        gap16,
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: context.colorScheme.primaryContainer.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: context.colorScheme.outline.withValues(alpha: 0.1),
            ),
          ),
          child: Row(
            children: [
              Icon(
                HugeIcons.strokeRoundedInformationCircle,
                size: 16,
                color: context.colorScheme.primary,
              ),
              gap8,
              Expanded(
                child: Text(
                  'AI will extract text content from PDF documents',
                  style: context.textTheme.bodySmall!.copyWith(
                    color: context.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTrainingHistory(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              HugeIcons.strokeRoundedTime04,
              color: context.colorScheme.secondary,
              size: 20,
            ),
            gap8,
            Text(
              'Training History',
              style: context.textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        gap16,

        // History Items
        _buildHistoryItem(
          context,
          'Website URL',
          'https://honda.com/civic/specs',
          '2023-11-01',
          HugeIcons.strokeRoundedGlobe,
          context.colorScheme.primary,
        ),
        gap12,
        _buildHistoryItem(
          context,
          'Plain Text',
          'Product specifications and features',
          '2023-10-15',
          HugeIcons.strokeRoundedNote,
          context.colorScheme.secondary,
        ),
        gap12,
        _buildHistoryItem(
          context,
          'PDF Document',
          'Training_Manual_v2.pdf',
          '2023-10-12',
          HugeIcons.strokeRoundedPdf01,
          context.colorScheme.tertiary,
        ),
        gap12,
        _buildHistoryItem(
          context,
          'Website URL',
          'https://example.com/flutter-guide',
          '2023-10-10',
          HugeIcons.strokeRoundedGlobe,
          context.colorScheme.primary,
        ),
      ],
    );
  }

  Widget _buildHistoryItem(
    BuildContext context,
    String type,
    String source,
    String date,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.colorScheme.outline.withValues(alpha: 0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.shadow.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: color,
              size: 18,
            ),
          ),
          gap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        type,
                        style: context.textTheme.bodySmall!.copyWith(
                          color: color,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      date,
                      style: context.textTheme.bodySmall!.copyWith(
                        color: context.colorScheme.onSurface.withValues(
                          alpha: 0.6,
                        ),
                      ),
                    ),
                  ],
                ),
                gap8,
                Text(
                  source,
                  style: context.textTheme.bodyMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          gap8,
          IconButton(
            onPressed: () {
              // TODO: Implement delete functionality
            },
            icon: Icon(
              HugeIcons.strokeRoundedDelete01,
              size: 18,
              color: context.colorScheme.error,
            ),
            constraints: const BoxConstraints(
              minWidth: 36,
              minHeight: 36,
            ),
          ),
        ],
      ),
    );
  }
}
