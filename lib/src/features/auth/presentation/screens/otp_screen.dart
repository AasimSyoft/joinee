import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';

import '../../../../../common_libs.dart';

class OtpScreen extends HookConsumerWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final otp = useState('');
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'We just sent you an SMS',
              style: context.textTheme.headlineMedium!.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            gap12,
            Text(
              'Enter the 6-digit code sent to your phone number\n+919876543210',
              style: context.textTheme.bodyMedium!.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
            gap16,
            Pinput(
              onChanged: (pin) => otp.value = pin,
              onCompleted: (pin) {
                otp.value = pin;
                
              },
              length: 6,
              autofocus: true,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
            ),
            gap24,
            FilledButton(
              style: FilledButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: otp.value.length == 6
                  ? () {
                      context.pushNamed(Routes.chooseAccountType.name);
                    }
                  : null,

              child: const Text('Verify'),
            ),
            gap24,
            RichText(
              text: TextSpan(
                style: context.textTheme.bodyMedium!.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
                children: [
                  const TextSpan(
                    text: 'Having trouble receiving the code? ',
                  ),
                  TextSpan(
                    text: 'Resend Code',
                    style: TextStyle(
                      color: context.colorScheme.primary,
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
