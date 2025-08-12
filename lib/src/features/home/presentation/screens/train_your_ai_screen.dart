import '../../../../../common_libs.dart';

class TrainYourAiScreen extends StatelessWidget {
  const TrainYourAiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = [
      'Train Me',
      'Un Answered',
      'Links',
      'Listings',
    ];
    final screens = [
      const TrainMe(),
      const UnAnswered(),
      const Links(),
      const Listings(),
    ];
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Train Your AI'),
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorSize: TabBarIndicatorSize.tab,
            tabs: tabs.map((tab) => Tab(text: tab)).toList(),
          ),
        ),
        body: Padding(
          padding: AppConstants.kDefaultPadding,
          child: TabBarView(children: screens),
        ),
      ),
    );
  }
}

class TrainMe extends StatelessWidget {
  const TrainMe({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: context.theme.dividerColor,
          ),
        ),
        color: context.colorScheme.surface,
      ),
      child: const Column(
        children: [
          Text('Train Me'),
        ],
      ),
    );
  }
}

class UnAnswered extends StatelessWidget {
  const UnAnswered({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class Links extends StatelessWidget {
  const Links({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class Listings extends StatelessWidget {
  const Listings({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
