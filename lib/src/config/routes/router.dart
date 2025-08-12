import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../common_libs.dart';
import '../../features/auth/presentation/screens/auth_screen.dart';
import '../../features/auth/presentation/screens/otp_screen.dart';
import '../../features/auth/presentation/screens/choose_account_type.dart';
import '../../features/auth/presentation/screens/create_your_profile_screen.dart';
import '../../features/auth/presentation/screens/create_business_profile_screen.dart';
import '../../features/chat/presentation/screens/chat_screen.dart';
import '../../features/chat/presentation/screens/inbox_screen.dart';
import '../../features/chat/presentation/screens/message_screen.dart';
import '../../features/home/presentation/screens/ai_suggestions_screen.dart';
import '../../features/home/presentation/screens/expert_profile_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/home/presentation/screens/matches_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import 'scaffold_with_nested_navigation.dart';

part 'router.g.dart';
part 'routes.dart';

@riverpod
GoRouter router(Ref ref) {
  final router = GoRouter(
    initialLocation: Routes.auth.path,
    routes: [
      GoRoute(
        path: Routes.onboarding.path,
        name: Routes.onboarding.name,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: Routes.auth.path,
        name: Routes.auth.name,
        builder: (context, state) => const AuthScreen(),
      ),
      GoRoute(
        path: Routes.otp.path,
        name: Routes.otp.name,
        builder: (context, state) => const OtpScreen(),
      ),
      GoRoute(
        path: Routes.chooseAccountType.path,
        name: Routes.chooseAccountType.name,
        builder: (context, state) => const ChooseAccountType(),
      ),
      GoRoute(
        path: Routes.createYourProfile.path,
        name: Routes.createYourProfile.name,
        builder: (context, state) => const CreateYourProfileScreen(),
      ),
      GoRoute(
        path: Routes.createBusinessProfile.path,
        name: Routes.createBusinessProfile.name,
        builder: (context, state) => const CreateBusinessProfileScreen(),
      ),
      StatefulShellRoute.indexedStack(
        pageBuilder: (_, s, navigationShell) => NoTransitionPage(
          child: ScaffoldWithNestedNavigation(
            navigationShell: navigationShell,
          ),
        ),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.home.path,
                name: Routes.home.name,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.search.path,
                name: Routes.search.name,
                builder: (context, state) => const MatchesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.inbox.path,
                name: Routes.inbox.name,
                builder: (context, state) => const InboxScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.chat.path,
                name: Routes.chat.name,
                builder: (context, state) => const ChatScreen(),
              ),
            ],
          ),
          // StatefulShellBranch(
          //   routes: [
          //     GoRoute(
          //       path: Routes.account.path,
          //       name: Routes.account.name,
          //       builder: (context, state) => const AccountScreen(),
          //     ),
          //   ],
          // ),
        ],
      ),
      GoRoute(
        path: Routes.message.path,
        name: Routes.message.name,
        builder: (context, state) {
          final contactName =
              state.uri.queryParameters['contactName'] ?? 'Unknown';
          final contactImage = state.uri.queryParameters['contactImage'];
          return MessageScreen(
            contactName: contactName,
            contactImage: contactImage,
          );
        },
      ),
      GoRoute(
        path: Routes.aiSuggestions.path,
        name: Routes.aiSuggestions.name,
        builder: (context, state) => const AiSuggestionsScreen(),
      ),
      GoRoute(
        path: Routes.expertProfile.path,
        name: Routes.expertProfile.name,
        builder: (context, state) => const ExpertProfileScreen(),
      ),
    ],
    debugLogDiagnostics: true,
  );
  ref.onDispose(router.dispose);
  return router;
}
