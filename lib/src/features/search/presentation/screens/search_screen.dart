import '../../../../../common_libs.dart';

class SearchScreen extends HookConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recentSearches = [
      'Flutter Developer',
      'React Intern',
      'UI/UX Designer',
      'Weight Loss Plan',
      'Dance Teacher',
    ];
    final topCategories = [
      '💪 Personal Trainer',
      '🥗 Nutritionist',
      '🧘 Yoga Teacher',
      '💃 Dance Teacher',
      '💻 Freelancer',
    ];
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            floating: true,
            title: const Text('Search'),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(60),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: ShapeDecoration(
                  shape: RoundedSuperellipseBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: context.theme.dividerColor,
                    ),
                  ),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'Search for anything',
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: Icon(HugeIcons.strokeRoundedSearch01),
                    isDense: true,
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: AppConstants.kDefaultPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(HugeIcons.strokeRoundedRefresh, size: 16),
                      gap12,
                      Text(
                        'Recent Searches',
                        style: context.textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      gap12,
                      const Expanded(
                        child: SubtleGradientLine(),
                      ),
                    ],
                  ),
                  gap12,
                  Wrap(
                    spacing: 6,
                    children: recentSearches
                        .map(
                          (e) => Chip(
                            label: Text(e),
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  gap32,
                  Row(
                    children: [
                      const Icon(HugeIcons.strokeRoundedFire02, size: 16),
                      gap12,
                      Text(
                        'Top Categories',
                        style: context.textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      gap12,
                      const Expanded(
                        child: SubtleGradientLine(),
                      ),
                    ],
                  ),
                  gap12,
                  Wrap(
                    spacing: 6,
                    children: topCategories
                        .map((e) => Chip(label: Text(e)))
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
