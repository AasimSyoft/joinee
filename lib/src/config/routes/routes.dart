part of 'router.dart';

enum Routes {
  onboarding,
  auth,
  otp,
  chooseAccountType,
  createYourProfile,
  createBusinessProfile,
  home,
  search,
  chat,
  inbox,
  message,
  account,
  aiSuggestions,
  expertProfile,
}

extension RoutesX on Routes {
  String get path => switch (this) {
    Routes.onboarding => '/onboarding',
    Routes.auth => '/auth',
    Routes.otp => '/otp',
    Routes.chooseAccountType => '/choose-account-type',
    Routes.createYourProfile => '/create-your-profile',
    Routes.createBusinessProfile => '/create-business-profile',
    Routes.home => '/',
    Routes.search => '/search',
    Routes.chat => '/chat',
    Routes.inbox => '/inbox',
    Routes.message => '/message',
    Routes.account => '/account',
    Routes.aiSuggestions => '/ai-suggestions',
    Routes.expertProfile => '/expert-profile',
  };
}
