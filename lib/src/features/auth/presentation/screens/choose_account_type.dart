import '../../../../../common_libs.dart';

class BusinessCategory {
  BusinessCategory({
    required this.name,
    required this.description,
    required this.emoji,
  });
  final String name;
  final String description;
  final String emoji;
}

class ChooseAccountType extends HookConsumerWidget {
  const ChooseAccountType({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final businessCategories = [
      BusinessCategory(
        name: 'I\'m a job seeker',
        description: 'Looking for job opportunities and career growth',
        emoji: '🙋',
      ),
      BusinessCategory(
        name: 'I\'m hiring',
        emoji: '💼',
        description: 'Looking to hire talent and build my team',
      ),
    ];
    final selectedAccountType = useState<String>('');
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: AppConstants.kDefaultPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Choose how you'll use the App",
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            gap8,
            Text(
              'Are you signing up for yourself or your business?',
              style: context.textTheme.bodyLarge?.copyWith(
                color: Colors.grey[700],
              ),
            ),
            gap24,
            Column(
              children: [
                ...businessCategories.map(
                  (category) => _AccountTypeCard(
                    title: category.name,
                    description: category.description,
                    emoji: category.emoji,
                    onTap: () {
                      selectedAccountType.value = category.name;
                      if (category.name == 'I\'m a job seeker') {
                        context.pushNamed(Routes.createYourProfile.name);
                      } else if (category.name == 'I\'m hiring') {
                        context.pushNamed(Routes.createBusinessProfile.name);
                      }
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountTypeCard extends StatelessWidget {
  const _AccountTypeCard({
    required this.title,
    required this.description,
    required this.emoji,
    required this.onTap,
  });
  final String title;
  final String description;
  final String emoji;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: ShapeDecoration(
          shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: context.theme.dividerColor,
            ),
          ),
        ),
        child: Row(
          children: [
            Text(
              emoji,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            gap16,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  gap4,
                  Text(
                    description,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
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
