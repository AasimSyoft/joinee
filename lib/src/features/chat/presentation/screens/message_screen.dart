import 'package:intl/intl.dart';

import '../../../../../common_libs.dart';

class MessageScreen extends HookConsumerWidget {
  const MessageScreen({
    required this.contactName,
    super.key,
    this.contactImage,
  });

  final String contactName;
  final String? contactImage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final messageController = useTextEditingController();
    final scrollController = useScrollController();

    // Mock conversation data
    final messages = [
      {
        'text': 'Hi, I need help with muscle gain and strength building',
        'isMe': true,
        'time': DateTime.now().subtract(const Duration(minutes: 30)),
      },
      {
        'text':
            "Hi there! I'm the assistant of Jayanth Kumar R, a specialist in goal-based fitness and exercise training. I'd love to guide you towards muscle gain and strength building.\n\nCould you let me know:\n- Are you looking for online or in-person training?",
        'isMe': false,
        'time': DateTime.now().subtract(const Duration(minutes: 29)),
      },
      {
        'text': 'online',
        'isMe': true,
        'time': DateTime.now().subtract(const Duration(minutes: 25)),
      },
      {
        'text':
            "The Monthly Online Fitness Session is perfect for building strength systematically. With structured coaching 5 days a week, you'll see visible gains fast.\n\nTransform your fitness journey today!",
        'isMe': false,
        'time': DateTime.now().subtract(const Duration(minutes: 24)),
        'hasServiceCards': true,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundImage: contactImage != null
                  ? NetworkImage(contactImage!)
                  : null,
              child: contactImage == null
                  ? Text(contactName[0].toUpperCase())
                  : null,
            ),
            gap12,
            Expanded(
              child: Text(
                contactName,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(HugeIcons.strokeRoundedCall),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(HugeIcons.strokeRoundedMoreVertical),
          ),
        ],
      ),
      body: Column(
        children: [
          // Date header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'Tuesday',
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ),

          // Messages list
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: AppConstants.kDefaultPadding,
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];
                final isMe = message['isMe']! as bool;
                final text = message['text']! as String;
                final time = message['time']! as DateTime;
                final hasServiceCards =
                    message['hasServiceCards'] as bool? ?? false;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: isMe
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.start,
                    children: [
                      // Message bubble
                      Container(
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width * 0.75,
                        ),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isMe
                              ? context.colorScheme.primaryContainer
                              : context.colorScheme.surfaceVariant,
                          borderRadius: BorderRadius.circular(16).copyWith(
                            bottomLeft: isMe
                                ? const Radius.circular(16)
                                : const Radius.circular(4),
                            bottomRight: isMe
                                ? const Radius.circular(4)
                                : const Radius.circular(16),
                          ),
                        ),
                        child: Text(
                          text,
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: isMe
                                ? context.colorScheme.onPrimaryContainer
                                : context.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),

                      // Time and status
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              DateFormat('h:mm a').format(time),
                              style: context.textTheme.bodySmall?.copyWith(
                                color: context.colorScheme.onSurface
                                    .withOpacity(0.6),
                              ),
                            ),
                            if (isMe) ...[
                              gap4,
                              Icon(
                                HugeIcons.strokeRoundedTick02,
                                size: 16,
                                color: context.colorScheme.primary,
                              ),
                            ],
                          ],
                        ),
                      ),

                      // Service cards (if applicable)
                      if (hasServiceCards) ...[
                        gap16,
                        _buildServiceCards(context),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),

          // Message input
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: context.colorScheme.surface,
              border: Border(
                top: BorderSide(
                  color: context.colorScheme.outline.withOpacity(0.2),
                ),
              ),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(HugeIcons.strokeRoundedAttachment02),
                ),
                Expanded(
                  child: TextField(
                    controller: messageController,
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: context.colorScheme.surfaceVariant,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      isDense: true,
                    ),
                  ),
                ),
                gap8,
                IconButton.filled(
                  onPressed: () {
                    if (messageController.text.trim().isNotEmpty) {
                      messageController.clear();
                    }
                  },
                  icon: const Icon(HugeIcons.strokeRoundedSent),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCards(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildServiceCard(
            context,
            title: 'Monthly Online\nFitness Session',
            price: '₹10000',
            subtitle: '1 Member',
            features: [
              'Structured Strength Coaching: Daily expert-led sessions ensure consistent progress in muscle gain and strength.',
              'Guaranteed Results: Build sustainable strength and see visible improvements in just weeks.',
              'Convenient Online Format: Train effectively from the comfort of your home.',
            ],
            buttonText: 'Join',
            buttonIcon: HugeIcons.strokeRoundedWhatsapp,
            onPressed: () {},
          ),
          gap12,
          _buildServiceCard(
            context,
            title: 'Online Trial Class',
            price: '₹1200',
            originalPrice: '₹1500',
            subtitle: 'G-Meet Minutes',
            features: [
              'Rapid Start: Actionable, tailored to your muscle strength needs within',
              'Trial Experience: Discover coaching style before ongoing sessions.',
              'Immediate Value: Jump start your strength-building journey',
            ],
            buttonText: 'Book',
            buttonIcon: HugeIcons.strokeRoundedCalendar03,
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(
    BuildContext context, {
    required String title,
    required String price,
    required String subtitle,
    required List<String> features,
    required String buttonText,
    required IconData buttonIcon,
    required VoidCallback onPressed,
    String? originalPrice,
  }) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.colorScheme.outline.withOpacity(0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.shadow.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with WhatsApp icon
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  HugeIcons.strokeRoundedWhatsapp,
                  color: Colors.green[600],
                  size: 20,
                ),
              ),
            ],
          ),

          gap8,

          // Price
          Row(
            children: [
              Text(
                price,
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.colorScheme.primary,
                ),
              ),
              if (originalPrice != null) ...[
                gap8,
                Text(
                  originalPrice,
                  style: context.textTheme.bodyMedium?.copyWith(
                    decoration: TextDecoration.lineThrough,
                    color: context.colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ],
              const Spacer(),
              Text(
                subtitle,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
            ],
          ),

          gap16,

          // Features
          ...features.map(
            (feature) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                      color: context.colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  gap8,
                  Expanded(
                    child: Text(
                      feature,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.onSurface.withOpacity(0.8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          gap16,

          // Action button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onPressed,
              icon: Icon(buttonIcon),
              label: Text(buttonText),
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colorScheme.primary,
                foregroundColor: context.colorScheme.onPrimary,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
