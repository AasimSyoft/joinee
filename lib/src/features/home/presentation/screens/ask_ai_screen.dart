import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:lottie/lottie.dart';

import '../../../../../common_libs.dart';

class AskAiScreen extends StatelessWidget {
  const AskAiScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: AppConstants.kDefaultPadding,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // const Spacer(),
              gap40,
              Lottie.asset(
                'assets/json/ai-logo.json',
                width: 200,
                height: 200,
              ),
              Text(
                'What are you \nlooking for today?',
                style: context.textTheme.displaySmall!.copyWith(
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              SizedBox(
                height: 50,
                child: ListView.separated(
                  separatorBuilder: (context, index) => gap8,
                  scrollDirection: Axis.horizontal,
                  itemCount: recentSearches.length,
                  itemBuilder: (context, index) => Chip(
                    label: Text(recentSearches[index]),
                    shape: RoundedSuperellipseBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              gap12,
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
              gap32,
            ],
          ),
        ),
      ),
    );
  }
}
