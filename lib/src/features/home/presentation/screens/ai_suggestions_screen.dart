import '../../../../../common_libs.dart';

class AiSuggestionsScreen extends HookWidget {
  const AiSuggestionsScreen({super.key});

  Widget _buildUserMessage(BuildContext context, String content) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: context.colorScheme.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          content,
          style: context.textTheme.bodyMedium!.copyWith(
            color: context.colorScheme.onPrimary,
          ),
        ),
      ),
    );
  }

  Widget _buildAiMessage(BuildContext context, String content) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: context.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          content,
          style: context.textTheme.bodyMedium!.copyWith(
            color: context.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  Widget _buildTrainerCard(BuildContext context, Map<String, dynamic> trainer) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colorScheme.outline.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.shadow.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => context.pushNamed(Routes.expertProfile.name),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: context.colorScheme.primaryContainer,
                  child: Text(
                    trainer['avatar'] as String,
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
                gap12,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        trainer['name'] as String,
                        style: context.textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                          color: context.colorScheme.onSurface,
                        ),
                      ),
                      Text(
                        trainer['title'] as String,
                        style: context.textTheme.bodyMedium!.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            gap12,

            // Stats row
            Row(
              children: [
                _buildStatChip(
                  context,
                  '💼',
                  trainer['experience'] as String,
                  context.colorScheme.secondary,
                ),
                gap8,
                _buildStatChip(
                  context,
                  '👥',
                  trainer['clients'] as String,
                  context.colorScheme.tertiary,
                ),
                if (trainer['followers'] != null) ...[
                  gap8,
                  _buildStatChip(
                    context,
                    '📷',
                    trainer['followers'] as String,
                    context.colorScheme.primary,
                  ),
                ],
              ],
            ),
            gap8,

            // Location
            Row(
              children: [
                Icon(
                  HugeIcons.strokeRoundedLocation01,
                  size: 16,
                  color: context.colorScheme.onSurface,
                ),
                gap4,
                Text(
                  trainer['location'] as String,
                  style: context.textTheme.bodySmall!.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            gap12,

            // Description
            Text(
              trainer['description'] as String,
              style: context.textTheme.bodyMedium!.copyWith(
                color: context.colorScheme.onSurface,
              ),
              maxLines: 5,
              overflow: TextOverflow.ellipsis,
            ),
            gap16,

            // CTA Button
            SizedBox(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.colorScheme.primary,
                  foregroundColor: context.colorScheme.onPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(HugeIcons.strokeRoundedSparkles, size: 16),
                    gap4,
                    Text(trainer['cta'] as String),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatChip(
    BuildContext context,
    String icon,
    String text,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 12)),
          gap4,
          Text(
            text,
            style: context.textTheme.bodySmall!.copyWith(
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSendEnquiryButton(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: BoxDecoration(
        border: Border.all(color: context.colorScheme.primary),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            HugeIcons.strokeRoundedSent,
            color: context.colorScheme.primary,
            size: 20,
          ),
          gap8,
          Text(
            'Send enquiry to all trainers',
            style: context.textTheme.bodyMedium!.copyWith(
              color: context.colorScheme.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickRepliesSection(
    BuildContext context,
    List<String> replies,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Explore more specific options:',
          style: context.textTheme.bodyMedium!.copyWith(
            fontWeight: FontWeight.w500,
            color: context.colorScheme.onSurface,
          ),
        ),
        gap12,
        Wrap(
          spacing: 4,
          children: replies
              .map(
                (reply) => Chip(
                  label: Text(
                    reply,
                    style: TextStyle(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  shape: RoundedSuperellipseBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildFeedbackButtons(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(HugeIcons.strokeRoundedThumbsUp),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(HugeIcons.strokeRoundedThumbsDown),
        ),
      ],
    );
  }

  Widget _buildLoadingIndicator(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                context.colorScheme.primary,
              ),
            ),
          ),
          gap12,
          Text(
            'Hold on, processing...',
            style: context.textTheme.bodyMedium!.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomInputArea(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        bottom: MediaQuery.of(context).padding.bottom + 16,
        top: 16,
      ),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: context.colorScheme.outline.withOpacity(0.2)),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Type a message...',
                hintStyle: TextStyle(
                  color: context.colorScheme.onSurfaceVariant,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(
                    color: context.colorScheme.outline.withOpacity(0.3),
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),
          gap8,
          Container(
            decoration: BoxDecoration(
              color: context.colorScheme.primary,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {},
              icon: Icon(
                HugeIcons.strokeRoundedMic01,
                color: context.colorScheme.onPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scrollController = useScrollController();

    final messages = [
      {
        'id': '1',
        'sender': 'user',
        'content': 'Personal trainer in Hyderabad',
        'isUser': true,
      },
      {
        'id': '2',
        'sender': 'ai',
        'content':
            'Here are some expert personal trainers available in Hyderabad to assist with your fitness and training needs.',
        'isUser': false,
      },
    ];

    final trainers = [
      {
        'name': 'Sinnoor C',
        'title': 'Personal Trainer',
        'experience': '10 yrs',
        'clients': '60 clients',
        'followers': '2K',
        'location': 'Hyderabad',
        'description':
            'Experienced personal trainer specializing in fitness and strength training with services directly available in Hyderabad.',
        'cta': 'Send enquiry',
        'avatar': '💪',
      },
      {
        'name': 'Prashanth R',
        'title': 'Fitness Trainer',
        'experience': '8 yrs',
        'clients': '200 clients',
        'followers': null,
        'location': 'Gachibowli',
        'description':
            'Dedicated fitness expert in advanced training, weight management, and personalized plans, serving clients across Gachibowli.',
        'cta': 'Send enquiry',
        'avatar': '🏋️',
      },
      {
        'name': 'Rajesh Kumar',
        'title': 'Yoga Instructor',
        'experience': '12 yrs',
        'clients': '150 clients',
        'followers': '5K',
        'location': 'Kukatpally',
        'description':
            'Certified yoga instructor specializing in Hatha and Vinyasa yoga with focus on flexibility and mindfulness.',
        'cta': 'Send enquiry',
        'avatar': '🧘‍♂️',
      },
    ];

    final quickReplies = [
      'Strength Training',
      'Weight Management',
      'Functional Fitness',
      'Prenatal Fitness',
      'Injury Recovery',
    ];

    return Scaffold(
      appBar: AppBar(
        // automaticallyImplyLeading: false,
        title: Row(
          spacing: 4,
          children: [
            Text(
              'ziif.ai',
              style: context.textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const Icon(HugeIcons.strokeRoundedSparkles, size: 20),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(HugeIcons.strokeRoundedBubbleChatAdd),
          ),
          gap12,
        ],
      ),
      // extendBodyBehindAppBar: true,
      body: Column(
        children: [
          Expanded(
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.only(
                top: 16,
                left: 16,
                right: 16,
                bottom: 16,
              ),
              children: [
                // User message
                _buildUserMessage(
                  context,
                  messages[0]['content']! as String,
                ),
                gap16,

                // AI response
                _buildAiMessage(context, messages[1]['content']! as String),
                gap20,

                // Trainer cards - Horizontal scroll
                SizedBox(
                  height: 300,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: trainers.length,
                    itemBuilder: (context, index) =>
                        _buildTrainerCard(context, trainers[index]),
                  ),
                ),
                gap20,
                // Send enquiry button
                _buildSendEnquiryButton(context),
                gap20,

                // Quick replies section
                _buildQuickRepliesSection(context, quickReplies),

                // Feedback buttons
                _buildFeedbackButtons(context),
                gap20,
              ],
            ),
          ),

          // Bottom input area
          _buildBottomInputArea(context),
        ],
      ),
    );
  }
}
