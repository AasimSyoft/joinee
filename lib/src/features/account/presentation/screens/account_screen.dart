import '../../../../../common_libs.dart';
import '../widgets/link_preview_card.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = <Tab>[
      const Tab(text: 'Ask Question'),
      const Tab(text: 'My Links'),
      const Tab(text: 'Services'),
    ];

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          shadowColor: Colors.transparent,
          backgroundColor: context.colorScheme.surface,
          foregroundColor: context.colorScheme.onSurface,
          actions: [
            PopupMenuButton(
              itemBuilder: (context) => [
                PopupMenuItem(
                  onTap: () {
                    context.goNamed(Routes.auth.name);
                  },
                  child: const Row(
                    spacing: 6,
                    children: [
                      Icon(HugeIcons.strokeRoundedLogout01),
                      Text('Logout'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxScrolled) {
            return [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    // Profile Header
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),
                      child: Column(
                        children: [
                          // Avatar
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFFE8E3FF),
                              border: Border.all(
                                color: const Color(0xFFE8E3FF),
                                width: 8,
                              ),
                            ),
                            child: ClipOval(
                              child: Container(
                                decoration: const BoxDecoration(
                                  color: Color(0xFFD4CCFF),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      'https://avatars.githubusercontent.com/u/62532648?v=4',
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          // Name
                          const Text(
                            'Sinnoor C',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          const SizedBox(height: 12),
                          // Bio
                          const Text(
                            // ignore: lines_longer_than_80_chars
                            'Building ziif.ai | 🚀  Automate your work,\nthe smart way.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF6B7280),
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: SliverAppBarDelegate(
                  TabBar(
                    tabs: tabs,
                    indicatorSize: TabBarIndicatorSize.tab,
                  ),
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              // Ask Question Tab
              const Center(child: Text('Ask Question Content')),
              // My Links Tab
              _buildMyLinksTab(),
              // Services Tab
              const Center(child: Text('Services Content')),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMyLinksTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          // Medium Link Preview
          LinkPreviewCard(
            link: 'https://medium.com/@sinnoorc',
            title: 'sinnoor c',
            icon: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text(
                  'M',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Bottom Cards Row
          Row(
            children: [
              // Reddit Card
              Expanded(
                child: LinkPreviewCard(
                  link: 'https://reddit.com/u/sinnoorc',
                  title: 'Reddit',
                  showPreview: false,
                  icon: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF4500),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.reddit,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Behance Card
              Expanded(
                child: LinkPreviewCard(
                  link: 'https://behance.net/sinnoorc',
                  title: 'behance',
                  showPreview: false,
                  icon: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1769FF),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        'Be',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Dribbble Card
          LinkPreviewCard(
            link: 'https://dribbble.com/sinnoorc',
            title: 'Dribbble',
            showPreview: false,
            icon: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFEA4C89),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Icon(
                  Icons.sports_basketball,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
