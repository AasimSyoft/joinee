import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../common_libs.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../core/widgets/text_field_widget.dart';

class AuthScreen extends HookConsumerWidget {
  const AuthScreen({super.key});

  void _handleSocialLogin(String provider, BuildContext context) {
    HapticFeedback.lightImpact();
    context.goNamed(Routes.home.name);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final formKey = useMemoized(GlobalKey<FormState>.new);
    final emailController = useTextEditingController();
    final isLoading = useState(false);
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: screenHeight - MediaQuery.of(context).padding.top,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(100),
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Text(
                    'J',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              gap32,

              // Title
              Text(
                'Join or sign in to unlock\nthe full experience',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                  height: 1.2,
                ),
              ),

              gap8,
              // Subtitle
              Text(
                'Meet your AI-powered twin that lives,\nlearns, and earns for you.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),

              const Spacer(),

              Form(
                key: formKey,
                child: Column(
                  children: [
                    TextFieldWidget(
                      textEditingController: emailController,
                      labelText: 'Email',
                      hintText: 'Enter your email',
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.done,
                    ),

                    gap16,

                    // Continue with email button
                    SizedBox(
                      height: 50,
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: isLoading.value
                            ? null
                            : () {
                                context.pushNamed(Routes.otp.name);
                              },
                        child: isLoading.value
                            ? SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: colorScheme.onPrimary,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Continue with email',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),

              gap24,

              // Terms and Privacy
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 14,
                    height: 1.4,
                  ),
                  children: [
                    const TextSpan(text: "By signing in, you agree to Ziif's "),
                    TextSpan(
                      text: 'Terms of Use',
                      style: TextStyle(
                        color: colorScheme.primary,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    const TextSpan(text: ' and '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: TextStyle(
                        color: colorScheme.primary,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    const TextSpan(text: '.'),
                  ],
                ),
              ),

              gap32,

              // Social login buttons
              Column(
                children: [
                  // Continue with Apple
                  SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => _handleSocialLogin('Apple', context),
                      icon: SvgPicture.asset(
                        Assets.svg.apple.path,
                        width: 20,
                        height: 20,
                      ),
                      label: const Text('Continue with Apple'),
                    ),
                  ),

                  gap12,

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: () => _handleSocialLogin('Google', context),
                      icon: SvgPicture.asset(
                        Assets.svg.google.path,
                        width: 20,
                        height: 20,
                      ),
                      label: const Text('Continue with Google'),
                    ),
                  ),
                ],
              ),

              gap32,
            ],
          ),
        ),
      ),
    );
  }
}
