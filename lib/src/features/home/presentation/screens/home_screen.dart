import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:lottie/lottie.dart';

import '../../../../../common_libs.dart';
import '../../../../../gen/assets.gen.dart';
import 'create_listing_screen.dart';
import 'listings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final knowledgeFeedItems = [
      const Column(
        spacing: 16,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _KnowledgeFeedItem(
            contentType: 'Website Analysis',
            title: 'Competitor Research - TechCorp',
            description:
                "Deep dive into TechCorp's product offerings, pricing strategy, and market positioning.",
            mediaType: _MediaType.image,
            mediaUrl: 'https://picsum.photos/400/200?random=1',
            isPublic: true,
          ),

          _KnowledgeFeedItem(
            contentType: 'Document',
            title: 'Marketing Strategy Q1 2024',
            description:
                'Comprehensive marketing plan including target audience analysis, campaign strategies, and budget allocation for the first quarter.',
            mediaType: _MediaType.pdf,
            mediaUrl: 'marketing_strategy_q1.pdf',
            isPublic: false,
          ),

          _KnowledgeFeedItem(
            contentType: 'Training Video',
            title: 'Product Demo Walkthrough',
            description:
                'Complete walkthrough of our latest product features and how customers can best utilize them.',
            mediaType: _MediaType.video,
            mediaUrl: 'product_demo.mp4',
            isPublic: false,
          ),

          _KnowledgeFeedItem(
            contentType: 'FAQ Collection',
            title: 'Customer Support FAQs',
            description:
                'Most frequently asked questions from customer support tickets with detailed answers and solutions.',
            mediaType: _MediaType.text,
            isPublic: true,
          ),
          _KnowledgeFeedItem(
            contentType: 'Case Study',
            title: 'AI Integration in E-commerce',
            description:
                'Detailed case study on how AI improved customer engagement and sales in an online retail platform.',
            mediaType: _MediaType.image,
            mediaUrl: 'https://picsum.photos/400/200?random=2',
            isPublic: true,
          ),

          _KnowledgeFeedItem(
            contentType: 'Research Paper',
            title: 'AI-Driven Customer Insights',
            description:
                'An in-depth analysis of using machine learning for customer segmentation and behavior prediction.',
            mediaType: _MediaType.pdf,
            mediaUrl: 'ai_customer_insights.pdf',
            isPublic: false,
          ),

          _KnowledgeFeedItem(
            contentType: 'Internal Memo',
            title: 'Team Goals - Q3 2024',
            description:
                'A concise memo outlining the quarterly objectives, OKRs, and ownership assignments for each squad.',
            mediaType: _MediaType.text,
            isPublic: true,
          ),
          gap24,
        ],
      ),
    ];
    final tabs = [
      'Training',
      'My Listings',
      'My Bookings',
      'My Reviews',
      'My Settings',
      'My Profile',
      'My Notifications',
      'My Messages',
    ];

    final tabViews = [
      // Training Tab Content
      ListView.separated(
        padding: AppConstants.kDefaultPadding,
        itemBuilder: (context, index) => knowledgeFeedItems[index],
        separatorBuilder: (context, index) => gap12,
        itemCount: knowledgeFeedItems.length,
      ),
      // My Listings Tab Content
      const ListingsScreen(),
      // Placeholder content for other tabs
      ...List.generate(
        6,
        (index) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                HugeIcons.strokeRoundedInformationCircle,
                size: 64,
                color: Colors.grey[400],
              ),
              gap16,
              Text(
                'Coming Soon',
                style: context.textTheme.headlineSmall?.copyWith(
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w600,
                ),
              ),
              gap8,
              Text(
                '${tabs[index + 2]} will be available in a future update',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[500],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    ];
    final searchSuggestions = <String>[
      '"Diet Plan"',
      '"Fitness Coach"',
      '"Fashion Stylist"',
      '"Personal Trainer"',
      '"Nutritionist"',
    ];
    final recentSearches = <String>[
      '🏃‍♂️ Nearby personal trainer',
      '📸 Wedding photographer',
      '💻 Flutter developer',
      '💰 Tax planning FY 25-26',
      '🏠 Budget-friendly interior designer',
      '💒 Wedding planner',
      '👨‍💻 Hire a software developer',
    ];

    final mid = (recentSearches.length / 2).ceil();
    final categories = [
      CategoryItem(
        title: 'Sell Products',
        description: 'Physical or digital products',
        icon: HugeIcons.strokeRoundedFile01,
        color: const Color(0xFF2196F3),
        image: Assets.images.categories.sellAProduct.path,
      ),
      CategoryItem(
        title: 'Offer Services',
        description: 'Professional services & skills',
        icon: HugeIcons.strokeRoundedUserMultiple02,
        color: const Color(0xFF4CAF50),
        image: Assets.images.categories.offerAService.path,
      ),
      CategoryItem(
        title: 'Hire People',
        description: 'Hire someone for a position',
        icon: HugeIcons.strokeRoundedBriefcase01,
        color: const Color(0xFF9C27B0),
        image: Assets.images.categories.postAJob.path,
      ),
      CategoryItem(
        title: 'Sell Properties',
        description: 'Real estate & rentals',
        icon: HugeIcons.strokeRoundedHome01,
        color: const Color(0xFFFF9800),
        image: Assets.images.categories.listAProperty.path,
      ),
      CategoryItem(
        title: 'Host an Event',
        description: 'Workshops, meetups & events',
        icon: HugeIcons.strokeRoundedCalendar03,
        color: const Color(0xFFE91E63),
        image: Assets.images.categories.hostAnEvent.path,
      ),
      CategoryItem(
        title: 'Share Expertise',
        description: 'Consulting & knowledge sharing',
        icon: HugeIcons.strokeRoundedSparkles,
        color: const Color(0xFF00BCD4),
        image: Assets.images.categories.shareExpertise.path,
      ),
      CategoryItem(
        title: 'Answer Queries',
        description: 'Freelance work & projects',
        icon: HugeIcons.strokeRoundedMegaphone02,
        color: const Color(0xFFFF5722),
        image: Assets.images.categories.promoteAGig.path,
      ),
      CategoryItem(
        title: 'Share a Skill',
        description: 'Teach others what you know',
        icon: HugeIcons.strokeRoundedAiBeautify,
        color: const Color(0xFF795548),
        image: Assets.images.categories.shareASkill.path,
      ),
      CategoryItem(
        title: 'Offer Help',
        description: 'Community support & assistance',
        icon: HugeIcons.strokeRoundedHelpCircle,
        color: const Color(0xFF607D8B),
        image: Assets.images.categories.offerHelp.path,
      ),
      CategoryItem(
        title: 'Sell my used stuff',
        description: 'Vehicles, furniture, appliances',
        icon: HugeIcons.strokeRoundedRefresh,
        color: const Color(0xFF8BC34A),
        image: Assets.images.categories.sellMyUsedStuff.path,
      ),
      CategoryItem(
        title: 'Rent my',
        description: 'Short-term rentals & sharing',
        icon: HugeIcons.strokeRoundedTime04,
        color: const Color(0xFF3F51B5),
        image: Assets.images.categories.rentMy.path,
      ),
      CategoryItem(
        title: 'Random',
        description: 'Surprise us!',
        icon: HugeIcons.strokeRoundedSparkles,
        color: const Color(0xFFFFC107),
        image: Assets.images.categories.random.path,
      ),
    ];
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        // body: NestedScrollView(
        //   headerSliverBuilder: (context, innerBoxScrolled) => [
        //     // SliverAppBar(
        //     //   floating: true,
        //     //   pinned: true,
        //     //   title: Row(
        //     //     spacing: 4,
        //     //     children: [
        //     //       Image.asset(
        //     //         'assets/images/logo.png',
        //     //         width: 24,
        //     //         height: 24,
        //     //       ),
        //     //       gap8,
        //     //       Text('ziif.ai', style: context.textTheme.titleLarge),
        //     //       // const Icon(HugeIcons.strokeRoundedSparkles, size: 20),
        //     //     ],
        //     //   ),
        //     //   actions: [
        //     //     IconButton.filledTonal(
        //     //       onPressed: () {},
        //     //       icon: const Icon(HugeIcons.strokeRoundedNotification02),
        //     //     ),
        //     //     gap12,
        //     //   ],
        //     // ),

        //     // Training section
        //     // SliverToBoxAdapter(
        //     //   child: Container(
        //     //     decoration: BoxDecoration(
        //     //       color: Colors.white,
        //     //       borderRadius: BorderRadius.circular(16),
        //     //     ),
        //     //     // margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        //     //     child: Column(
        //     //       children: [
        //     //         Column(
        //     //           crossAxisAlignment: CrossAxisAlignment.start,
        //     //           children: [
        //     //             // Mind section
        //     //             Padding(
        //     //               padding: const EdgeInsets.all(16),
        //     //               child: Column(
        //     //                 crossAxisAlignment: CrossAxisAlignment.start,
        //     //                 children: [
        //     //                   Row(
        //     //                     children: [
        //     //                       // Profile avatar
        //     //                       const CircleAvatar(
        //     //                         radius: 20,
        //     //                         backgroundImage: NetworkImage(
        //     //                           'https://avatars.githubusercontent.com/u/62532648?v=4',
        //     //                         ),
        //     //                       ),
        //     //                       gap12,
        //     //                       Expanded(
        //     //                         child: InkWell(
        //     //                           onTap: () {
        //     //                             Navigator.of(
        //     //                               context,
        //     //                               rootNavigator: true,
        //     //                             ).push(
        //     //                               MaterialPageRoute<void>(
        //     //                                 fullscreenDialog: true,
        //     //                                 builder: (context) =>
        //     //                                     const TrainYourAISheet(),
        //     //                               ),
        //     //                             );
        //     //                           },
        //     //                           child: Container(
        //     //                             decoration: BoxDecoration(
        //     //                               border: Border.all(
        //     //                                 color: Colors.grey[300]!,
        //     //                               ),
        //     //                               borderRadius: BorderRadius.circular(
        //     //                                 20,
        //     //                               ),
        //     //                             ),
        //     //                             padding: const EdgeInsets.all(12),
        //     //                             margin: const EdgeInsets.only(
        //     //                               right: 12,
        //     //                             ),
        //     //                             child: Row(
        //     //                               children: [
        //     //                                 Text(
        //     //                                   'Train your AI',
        //     //                                   style:
        //     //                                       context.textTheme.bodyMedium,
        //     //                                 ),
        //     //                                 const Spacer(),
        //     //                                 Icon(
        //     //                                   HugeIcons
        //     //                                       .strokeRoundedMagicWand05,
        //     //                                   size: 20,
        //     //                                   color: Colors.grey[600],
        //     //                                 ),
        //     //                               ],
        //     //                             ),
        //     //                           ),
        //     //                         ),
        //     //                       ),
        //     //                     ],
        //     //                   ),
        //     //                   // Container(
        //     //                   //   padding: const EdgeInsets.all(12),
        //     //                   //   decoration: BoxDecoration(
        //     //                   //     color: Colors.blue[50],
        //     //                   //     borderRadius: BorderRadius.circular(12),
        //     //                   //     border: Border.all(
        //     //                   //       color: Colors.blue[100]!,
        //     //                   //     ),
        //     //                   //   ),
        //     //                   //   child: Column(
        //     //                   //     crossAxisAlignment: CrossAxisAlignment.start,
        //     //                   //     children: [
        //     //                   //       Row(
        //     //                   //         children: [
        //     //                   //           Icon(
        //     //                   //             HugeIcons.strokeRoundedAiLearning,
        //     //                   //             size: 16,
        //     //                   //             color: Colors.blue[700],
        //     //                   //           ),
        //     //                   //           gap8,
        //     //                   //           Text(
        //     //                   //             'Training Progress',
        //     //                   //             style: TextStyle(
        //     //                   //               fontSize: 14,
        //     //                   //               fontWeight: FontWeight.w600,
        //     //                   //               color: Colors.blue[700],
        //     //                   //             ),
        //     //                   //           ),
        //     //                   //           const Spacer(),
        //     //                   //           Text(
        //     //                   //             '7/10 documents',
        //     //                   //             style: TextStyle(
        //     //                   //               fontSize: 12,
        //     //                   //               color: Colors.blue[600],
        //     //                   //               fontWeight: FontWeight.w500,
        //     //                   //             ),
        //     //                   //           ),
        //     //                   //         ],
        //     //                   //       ),
        //     //                   //       gap8,
        //     //                   //       ClipRRect(
        //     //                   //         borderRadius: BorderRadius.circular(4),
        //     //                   //         child: LinearProgressIndicator(
        //     //                   //           value: 0.7, // 70% progress
        //     //                   //           backgroundColor: Colors.blue[100],
        //     //                   //           valueColor:
        //     //                   //               AlwaysStoppedAnimation<Color>(
        //     //                   //                 Colors.blue[600]!,
        //     //                   //               ),
        //     //                   //           minHeight: 6,
        //     //                   //         ),
        //     //                   //       ),
        //     //                   //     ],
        //     //                   //   ),
        //     //                   // ),
        //     //                 ],
        //     //               ),
        //     //             ),

        //     //             // Action buttons
        //     //             Row(
        //     //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //     //               children: [
        //     //                 // Live button
        //     //                 Expanded(
        //     //                   child: TextButton.icon(
        //     //                     onPressed: () {},
        //     //                     icon: Icon(
        //     //                       HugeIcons.strokeRoundedPdf01,
        //     //                       color: Colors.red[600],
        //     //                       size: 20,
        //     //                     ),
        //     //                     label: Text(
        //     //                       'PDF',
        //     //                       style: TextStyle(
        //     //                         color: Colors.grey[700],
        //     //                         fontWeight: FontWeight.w600,
        //     //                       ),
        //     //                     ),
        //     //                   ),
        //     //                 ),

        //     //                 // Photo button
        //     //                 Expanded(
        //     //                   child: TextButton.icon(
        //     //                     onPressed: () {},
        //     //                     icon: Icon(
        //     //                       HugeIcons.strokeRoundedGlobe,
        //     //                       color: Colors.green[600],
        //     //                       size: 20,
        //     //                     ),
        //     //                     label: Text(
        //     //                       'Website',
        //     //                       style: TextStyle(
        //     //                         color: Colors.grey[700],
        //     //                         fontWeight: FontWeight.w600,
        //     //                       ),
        //     //                     ),
        //     //                   ),
        //     //                 ),

        //     //                 // Feeling button
        //     //                 Expanded(
        //     //                   child: TextButton.icon(
        //     //                     onPressed: () {
        //     //                       showModalBottomSheet<void>(
        //     //                         context: context,
        //     //                         useRootNavigator: true,
        //     //                         builder: (context) =>
        //     //                             const MoreTrainingOptions(),
        //     //                       );
        //     //                     },
        //     //                     icon: const Icon(
        //     //                       HugeIcons.strokeRoundedMore01,
        //     //                       color: Colors.purple,
        //     //                       size: 20,
        //     //                     ),
        //     //                     label: Text(
        //     //                       'More',
        //     //                       style: TextStyle(
        //     //                         color: Colors.grey[700],
        //     //                         fontWeight: FontWeight.w600,
        //     //                       ),
        //     //                     ),
        //     //                   ),
        //     //                 ),
        //     //               ],
        //     //             ),
        //     //           ],
        //     //         ),
        //     //       ],
        //     //     ),
        //     //   ),
        //     // ),

        //     // // TabBar as SliverPersistentHeader
        //     // SliverPersistentHeader(
        //     //   pinned: true,
        //     //   delegate: _TabBarDelegate(
        //     //     TabBar(
        //     //       tabs: tabs.map((tab) => Tab(text: tab)).toList(),
        //     //       isScrollable: true,
        //     //       indicatorSize: TabBarIndicatorSize.tab,
        //     //       tabAlignment: TabAlignment.start,
        //     //       labelColor: context.colorScheme.onSurface,
        //     //       unselectedLabelColor: context.colorScheme.onSurface
        //     //           .withValues(
        //     //             alpha: 0.6,
        //     //           ),
        //     //       labelStyle: context.textTheme.bodyMedium!.copyWith(
        //     //         fontWeight: FontWeight.w600,
        //     //       ),
        //     //       indicatorAnimation: TabIndicatorAnimation.linear,
        //     //     ),
        //     //   ),
        //     // ),
        //   ],
        //   body: TabBarView(
        //     children: tabViews,
        //   ),
        // ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: AppConstants.kDefaultPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Lottie.asset(
                    'assets/json/ai-logo.json',
                    width: 100,
                    height: 100,
                  ),
                ),
                Center(
                  child: Text(
                    'What are you looking for today?',
                    style: context.textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                gap20,
                SizedBox(
                  height: 50,
                  child: TextField(
                    decoration: InputDecoration(
                      hint: SizedBox(
                        height: 50,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            const Text('Search for '),
                            DefaultTextStyle(
                              style: context.textTheme.bodyMedium!,
                              child: AnimatedTextKit(
                                repeatForever: true,
                                pause: const Duration(milliseconds: 200),
                                animatedTexts: searchSuggestions
                                    .map(RotateAnimatedText.new)
                                    .toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
                      prefixIcon: const Icon(
                        HugeIcons.strokeRoundedSearch01,
                      ),
                      suffixIcon: const Icon(HugeIcons.strokeRoundedMic01),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onTapOutside: (event) => FocusScope.of(context).unfocus(),
                  ),
                ),
                gap12,
                //create 2 list with horizontal scroll view using half of the recentSearches
                SizedBox(
                  height: 45,
                  child: ListView.separated(
                    separatorBuilder: (context, index) => gap12,
                    scrollDirection: Axis.horizontal,
                    itemCount: recentSearches.sublist(0, mid).length,
                    itemBuilder: (context, index) {
                      final item = recentSearches[index];
                      return Chip(
                        label: Text(item),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        backgroundColor: context.colorScheme.surface,
                      );
                    },
                  ),
                ),
                SizedBox(
                  height: 45,
                  child: ListView.separated(
                    separatorBuilder: (context, index) => gap12,
                    scrollDirection: Axis.horizontal,
                    itemCount: recentSearches.sublist(mid).length,
                    itemBuilder: (context, index) => Chip(
                      label: Text(recentSearches[index + mid]),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      backgroundColor: context.colorScheme.surface,
                    ),
                  ),
                ),
                gap24,
                Text(
                  'Create your AI copy to',
                  style: context.textTheme.titleMedium!.copyWith(
                    color: context.colorScheme.onSurface,
                  ),
                ),
                gap12,

                GridView.builder(
                  shrinkWrap: true,
                  primary: false,
                  padding: EdgeInsets.zero,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 1.1,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: category.color.withValues(alpha: 0.1),
                          ),
                          padding: const EdgeInsets.all(16),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset(
                              category.image,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  decoration: BoxDecoration(
                                    color: category.color.withValues(
                                      alpha: 0.1,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Icon(
                                    category.icon,
                                    size: 40,
                                    color: category.color,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        gap8,
                        Text(
                          category.title,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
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
    );
  }
}

// TabBar Delegate for SliverPersistentHeader
class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  _TabBarDelegate(this.tabBar);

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
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
      ),
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(_TabBarDelegate oldDelegate) {
    return tabBar != oldDelegate.tabBar;
  }
}

enum _MediaType { image, pdf, video, text }

class _KnowledgeFeedItem extends StatelessWidget {
  const _KnowledgeFeedItem({
    required this.contentType,
    required this.title,
    required this.description,
    required this.mediaType,
    required this.isPublic,
    this.mediaUrl,
  });

  final String contentType;
  final String title;
  final String description;
  final _MediaType mediaType;
  final String? mediaUrl;
  final bool isPublic;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Content header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            title,
                            style: context.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          gap8,
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: isPublic
                                  ? Colors.green[50]
                                  : Colors.orange[50],
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: context.theme.dividerColor,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isPublic
                                      ? HugeIcons.strokeRoundedGlobe02
                                      : HugeIcons.strokeRoundedLock,
                                  size: 10,
                                ),
                                gap4,
                                Text(
                                  isPublic ? 'Public' : 'Private',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      gap4,
                      Text(
                        contentType,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Post content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              description,
              style: context.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[700],
                height: 1.4,
              ),
            ),
          ),

          // Media content
          if (mediaUrl != null) ...[
            gap12,
            _buildMediaContent(),
          ],

          // Post actions
        ],
      ),
    );
  }

  Widget _buildMediaContent() {
    switch (mediaType) {
      case _MediaType.image:
        return Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              mediaUrl!,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[200],
                  child: Icon(
                    HugeIcons.strokeRoundedImage01,
                    size: 48,
                    color: Colors.grey[400],
                  ),
                );
              },
            ),
          ),
        );
      case _MediaType.pdf:
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.red[50],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.red[200]!),
          ),
          child: Row(
            children: [
              Icon(
                HugeIcons.strokeRoundedPdf01,
                size: 32,
                color: Colors.red[600],
              ),
              gap12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mediaUrl!,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.red[700],
                      ),
                    ),
                    Text(
                      'PDF Document',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.red[600],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                HugeIcons.strokeRoundedDownload01,
                size: 20,
                color: Colors.red[600],
              ),
            ],
          ),
        );
      case _MediaType.video:
        return Container(
          height: 200,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              const Icon(
                HugeIcons.strokeRoundedPlay,
                size: 48,
                color: Colors.white,
              ),
              Positioned(
                bottom: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    mediaUrl!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      case _MediaType.text:
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.purple[50],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.purple[200]!),
          ),
          child: Row(
            children: [
              Icon(
                HugeIcons.strokeRoundedNote,
                size: 32,
                color: Colors.purple[600],
              ),
              gap12,
              Expanded(
                child: Text(
                  'Text-based knowledge content',
                  style: TextStyle(
                    color: Colors.purple[700],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        );
    }
  }
}

class TrainYourAISheet extends HookConsumerWidget {
  const TrainYourAISheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textController = useTextEditingController();
    final selectedVisibility = useState('Everyone');
    final hasContent = useState(false);

    useEffect(() {
      void listener() {
        hasContent.value = textController.text.trim().isNotEmpty;
      }

      textController.addListener(listener);
      return () => textController.removeListener(listener);
    }, [textController]);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close),
        ),
        title: const Text(
          'Train your AI',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: FilledButton(
              onPressed: hasContent.value
                  ? () {
                      // Handle training action
                      Navigator.of(context).pop();
                    }
                  : null,
              style: FilledButton.styleFrom(
                backgroundColor: hasContent.value
                    ? context.colorScheme.primary
                    : Colors.grey[300],
                foregroundColor: hasContent.value
                    ? context.colorScheme.onPrimary
                    : Colors.grey[600],
                padding: const EdgeInsets.symmetric(horizontal: 20),
              ),
              child: const Text('Train'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            gap12,

            // Main content card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile section
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 24,
                          backgroundImage: NetworkImage(
                            'https://avatars.githubusercontent.com/u/62532648?v=4',
                          ),
                        ),
                        gap12,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Sinnoor C',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              gap4,
                              InkWell(
                                onTap: () => _showVisibilitySheet(
                                  context,
                                  selectedVisibility,
                                ),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[100],
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: Colors.grey[300]!,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        _getVisibilityIcon(
                                          selectedVisibility.value,
                                        ),
                                        size: 12,
                                        color: Colors.grey[600],
                                      ),
                                      gap4,
                                      Text(
                                        selectedVisibility.value,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[700],
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      gap4,
                                      Icon(
                                        Icons.keyboard_arrow_down,
                                        size: 16,
                                        color: Colors.grey[600],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Text input area
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextField(
                      controller: textController,
                      maxLines: 6,
                      decoration: InputDecoration(
                        hintText: "What's on your mind for your AI to learn?",
                        hintStyle: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[500],
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),

                  gap16,

                  // Visibility info banner
                  if (selectedVisibility.value != 'Everyone')
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: context.colorScheme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _getVisibilityIcon(selectedVisibility.value),
                            size: 16,
                            color: context.colorScheme.primary,
                          ),
                          gap8,
                          Expanded(
                            child: Text(
                              'Your training data is set to ${selectedVisibility.value}. ${_getVisibilityDescription(selectedVisibility.value)}',
                              style: TextStyle(
                                fontSize: 14,
                                color: context.colorScheme.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  gap16,
                ],
              ),
            ),

            gap12,

            // Media options card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Add to your training',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    gap16,

                    // First row of options
                    Row(
                      children: [
                        Expanded(
                          child: _MediaOptionTile(
                            icon: HugeIcons.strokeRoundedPdf01,
                            label: 'PDF',
                            color: const Color(0xFFE74C3C),
                            onTap: () => _handleMediaOption('PDF'),
                          ),
                        ),
                        gap12,
                        Expanded(
                          child: _MediaOptionTile(
                            icon: HugeIcons.strokeRoundedGlobe,
                            label: 'Website',
                            color: const Color(0xFF3498DB),
                            onTap: () => _handleMediaOption('Website'),
                          ),
                        ),
                        gap12,
                        Expanded(
                          child: _MediaOptionTile(
                            icon: HugeIcons.strokeRoundedImage01,
                            label: 'Image',
                            color: const Color(0xFF2ECC71),
                            onTap: () => _handleMediaOption('Image'),
                          ),
                        ),
                      ],
                    ),

                    gap12,

                    // Second row of options
                    Row(
                      children: [
                        Expanded(
                          child: _MediaOptionTile(
                            icon: HugeIcons.strokeRoundedVideo01,
                            label: 'Video',
                            color: const Color(0xFFF39C12),
                            onTap: () => _handleMediaOption('Video'),
                          ),
                        ),
                        gap12,
                        Expanded(
                          child: _MediaOptionTile(
                            icon: HugeIcons.strokeRoundedFile01,
                            label: 'Excel/CSV',
                            color: const Color(0xFF1ABC9C),
                            onTap: () => _handleMediaOption('Excel'),
                          ),
                        ),
                        gap12,
                        Expanded(
                          child: _MediaOptionTile(
                            icon: HugeIcons.strokeRoundedMore01,
                            label: 'More',
                            color: const Color(0xFF9B59B6),
                            onTap: () => _showMoreOptions(context),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            gap20,
          ],
        ),
      ),
    );
  }

  void _handleMediaOption(String type) {
    // Handle different media type selections
  }

  void _showMoreOptions(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const MoreTrainingOptions(),
    );
  }

  void _showVisibilitySheet(
    BuildContext context,
    ValueNotifier<String> selectedVisibility,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (context) => TrainingVisibilitySheet(
          selectedVisibility: selectedVisibility.value,
          onVisibilityChanged: (visibility) {
            selectedVisibility.value = visibility;
            Navigator.of(context).pop();
          },
        ),
      ),
    );
  }

  IconData _getVisibilityIcon(String visibility) {
    switch (visibility) {
      case 'Everyone':
        return HugeIcons.strokeRoundedGlobe02;
      case 'Friends':
        return HugeIcons.strokeRoundedUserGroup;
      case 'Only me':
        return HugeIcons.strokeRoundedLock;
      default:
        return HugeIcons.strokeRoundedGlobe02;
    }
  }

  String _getVisibilityDescription(String visibility) {
    switch (visibility) {
      case 'Friends':
        return 'Your friends can see and benefit from this training.';
      case 'Only me':
        return 'Only you can access this training data.';
      default:
        return 'Anyone can see this training data.';
    }
  }
}

class _MediaOptionTile extends StatelessWidget {
  const _MediaOptionTile({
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
          border: Border.all(color: Colors.grey[200]!),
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
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TrainingVisibilitySheet extends StatelessWidget {
  const TrainingVisibilitySheet({
    required this.selectedVisibility,
    required this.onVisibilityChanged,
    super.key,
  });

  final String selectedVisibility;
  final Function(String) onVisibilityChanged;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Training visibility'),
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Illustration
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildPersonIllustration(Colors.brown),
                  _buildPersonIllustration(Colors.blue),
                  _buildPersonIllustration(Colors.orange),
                ],
              ),
            ),

            gap16,

            const Text(
              'We care about your privacy and want to give you more ways to control who benefits from your AI training. You can set a default visibility for future training sessions.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.black87,
                height: 1.4,
              ),
            ),

            gap20,

            const Text(
              'Choose training visibility',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            gap16,

            _VisibilityOption(
              icon: HugeIcons.strokeRoundedGlobe02,
              title: 'Everyone',
              subtitle: 'Anyone on or off ziif.ai',
              isSelected: selectedVisibility == 'Everyone',
              onTap: () => onVisibilityChanged('Everyone'),
            ),

            _VisibilityOption(
              icon: HugeIcons.strokeRoundedUserGroup,
              title: 'Friends',
              subtitle: 'Your friends on ziif.ai',
              isSelected: selectedVisibility == 'Friends',
              onTap: () => onVisibilityChanged('Friends'),
            ),

            _VisibilityOption(
              icon: HugeIcons.strokeRoundedLock,
              title: 'Only me',
              subtitle: 'Only you',
              isSelected: selectedVisibility == 'Only me',
              onTap: () => onVisibilityChanged('Only me'),
            ),

            gap20,

            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                style: FilledButton.styleFrom(
                  backgroundColor: context.colorScheme.primary,
                  foregroundColor: context.colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'Done',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            gap20,
          ],
        ),
      ),
    );
  }

  Widget _buildPersonIllustration(Color color) {
    return Container(
      width: 60,
      height: 80,
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        Icons.person,
        color: color,
        size: 40,
      ),
    );
  }
}

class _VisibilityOption extends StatelessWidget {
  const _VisibilityOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 20,
                color: Colors.black87,
              ),
            ),
            gap16,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? context.colorScheme.primary
                      : Colors.grey[400]!,
                  width: 2,
                ),
                color: isSelected
                    ? context.colorScheme.primary
                    : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      size: 12,
                      color: Colors.white,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class MoreTrainingOptions extends StatelessWidget {
  const MoreTrainingOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'More training options',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          gap20,

          _buildTrainingOption(
            icon: HugeIcons.strokeRoundedNote,
            title: 'Text Document',
            subtitle: 'Upload .txt, .docx files',
            color: const Color(0xFF9B59B6),
          ),

          _buildTrainingOption(
            icon: HugeIcons.strokeRoundedLink01,
            title: 'Social Links',
            subtitle: 'LinkedIn, Twitter profiles',
            color: const Color(0xFFE74C3C),
          ),

          _buildTrainingOption(
            icon: HugeIcons.strokeRoundedDashboardSquare03,
            title: 'Product Catalog',
            subtitle: 'E-commerce or service catalog',
            color: const Color(0xFF1ABC9C),
          ),

          _buildTrainingOption(
            icon: HugeIcons.strokeRoundedDatabase01,
            title: 'Database Export',
            subtitle: 'JSON, XML data exports',
            color: const Color(0xFFF39C12),
          ),

          _buildTrainingOption(
            icon: HugeIcons.strokeRoundedVideo01,
            title: 'Audio/Podcast',
            subtitle: 'MP3, WAV audio files',
            color: const Color(0xFF3498DB),
          ),

          gap20,
        ],
      ),
    );
  }

  Widget _buildTrainingOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Builder(
      builder: (context) => ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Container(
          padding: const EdgeInsets.all(8),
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
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        onTap: () {
          Navigator.of(context).pop();
          // Handle specific training option
        },
      ),
    );
  }
}
