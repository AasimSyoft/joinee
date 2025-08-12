import 'dart:ui';

import 'package:animate_gradient/animate_gradient.dart';

import '../../../../../common_libs.dart';
import '../../../../config/routes/scaffold_with_nested_navigation.dart';

class OldHomeScreen extends HookWidget {
  const OldHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          onPressed: () =>
              ScaffoldWithNavigationBar.scaffoldKey.currentState?.openDrawer(),
          icon: const Icon(HugeIcons.strokeRoundedMenu01),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 4,
          children: [
            Text('ziif.ai', style: context.textTheme.titleLarge),
            const Icon(HugeIcons.strokeRoundedSparkles, size: 20),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(HugeIcons.strokeRoundedNotification02),
          ),
        ],
      ),
      body: AnimateGradient(
        primaryBeginGeometry: AlignmentDirectional.bottomCenter,
        primaryEndGeometry: const AlignmentDirectional(0, 2),
        secondaryBeginGeometry: const AlignmentDirectional(2, 0),
        secondaryEndGeometry: const AlignmentDirectional(0, -0.8),
        textDirectionForGeometry: TextDirection.rtl,
        primaryColors: const [
          Color(0xFFE8E5FF),
          Color(0xFFF0E8FF),
          Color(0xFFF5F0FF),
          Color(0xFFFFE8F5),
          Colors.white,
        ],
        secondaryColors: const [
          Color(0xFFE8E5FF),
          Color(0xFFF0E8FF),
          Color(0xFFF5F0FF),
          Color(0xFFFFE8F5),
          Colors.white,
        ],
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: SingleChildScrollView(
            padding: AppConstants.kDefaultPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with gradient orb
                Center(
                  child: Column(
                    children: [
                      gap24,
                      Text(
                        'What are you looking for today?',
                        style: context.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: context.colorScheme.onSurface,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                gap24,

                Container(
                  decoration: BoxDecoration(
                    color: context.colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: context.colorScheme.shadow.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search for "Fitness coach"',
                      hintStyle: TextStyle(
                        color: context.colorScheme.onSurface.withOpacity(0.6),
                        fontSize: 16,
                      ),
                      prefixIcon: Icon(
                        HugeIcons.strokeRoundedSearch01,
                        color: context.colorScheme.onSurface.withOpacity(0.6),
                      ),
                      suffixIcon: Container(
                        margin: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: context.colorScheme.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          HugeIcons.strokeRoundedRefresh,
                          color: context.colorScheme.onPrimary,
                          size: 20,
                        ),
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                    ),
                  ),
                ),
                gap16,

                // Suggestion Chips
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildSuggestionChip(
                      context,
                      'Personal trainer in Hyderabad',
                    ),
                    _buildSuggestionChip(context, 'Tax planning FY 25-26'),
                    _buildSuggestionChip(context, 'Hire a developer'),
                    _buildSuggestionChip(
                      context,
                      'Wedding sangeet choreographer',
                    ),
                  ],
                ),
                gap32,

                // Categories Section
                Row(
                  children: [
                    const Text(
                      '🎯',
                      style: TextStyle(fontSize: 24),
                    ),
                    gap8,
                    Text(
                      'Explore Categories',
                      style: context.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: context.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                gap16,

                // Categories Grid
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  childAspectRatio: 2.5,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
                    _buildCategoryCard(context, '💼', 'Find a job'),
                    _buildCategoryCard(context, '🛍️', 'Sell something'),
                    _buildCategoryCard(context, '🧰', 'Offer my skills'),
                    _buildCategoryCard(
                      context,
                      '👥',
                      'Meet people / Socialize',
                    ),
                    _buildCategoryCard(
                      context,
                      '⚽',
                      'Join hobby / sports groups',
                    ),
                    _buildCategoryCard(
                      context,
                      '🫂',
                      'Ask for help / Counseling',
                    ),
                    _buildCategoryCard(context, '✈️', 'Find a travel partner'),
                    _buildCategoryCard(
                      context,
                      '❤️',
                      'Volunteer or connect with causes',
                    ),
                    _buildCategoryCard(
                      context,
                      '🏠',
                      'Find housing / roommates',
                    ),
                    _buildCategoryCard(
                      context,
                      '📦',
                      'Buy / Sell household items',
                    ),
                    _buildCategoryCard(context, '🎓', 'Teach or mentor'),
                    _buildCategoryCard(
                      context,
                      '💬',
                      'Talk to fans / Share updates',
                    ),
                  ],
                ),
                gap32,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSuggestionChip(BuildContext context, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: context.theme.dividerColor,
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, String emoji, String title) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerHighest.withOpacity(0.7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.colorScheme.outline.withOpacity(0.1),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            // Handle category tap
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Text(
                  emoji,
                  style: const TextStyle(fontSize: 24),
                ),
                gap12,
                Expanded(
                  child: Text(
                    title,
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: context.colorScheme.onSurface,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
