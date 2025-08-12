import '../../../../../common_libs.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  final TextEditingController _searchController = TextEditingController();

  final recentSearchesSummary = <String>[
    'Logo designer for a startup pitch deck',
    'AI tools to automate customer support',
    'Best cafes in Bangalore with WiFi',
    'React Native expert for quick bug fixes',
    'Marketing consultant for Instagram growth',
    'Freelancer for 3D product mockups',
    'Affordable home automation installer',
    'Copywriter for tech landing page',
  ];

  List<String> _filteredMenuItems = [];

  @override
  void initState() {
    super.initState();
    _filteredMenuItems = recentSearchesSummary;
    _searchController.addListener(_handleSearchChanged);
  }

  @override
  void dispose() {
    _searchController
      ..removeListener(_handleSearchChanged)
      ..dispose();
    super.dispose();
  }

  void _handleSearchChanged() {
    setState(() {
      if (_searchController.text.isEmpty) {
        _filteredMenuItems = recentSearchesSummary;
      } else {
        _filteredMenuItems = recentSearchesSummary
            .where(
              (item) => item.toLowerCase().contains(
                _searchController.text.toLowerCase(),
              ),
            )
            .toList();
      }
    });
  }

  void _handleMenuItemTap(String item) {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: const Icon(HugeIcons.strokeRoundedSearch01),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  isDense: true,
                ),
              ),
            ),
            gap4,
            Expanded(
              child: ListView.builder(
                itemCount: _filteredMenuItems.length,
                itemBuilder: (context, index) {
                  final item = _filteredMenuItems[index];
                  return ListTile(
                    title: Text(item, style: context.textTheme.bodyMedium),
                    onTap: () => _handleMenuItemTap(item),
                  );
                },
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(
                      'https://avatars.githubusercontent.com/u/62532648?v=4',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Sinnoor C',
                      style: context.textTheme.bodyLarge,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(HugeIcons.strokeRoundedAdd01),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
