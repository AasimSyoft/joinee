import '../../../../../common_libs.dart';
import '../../data/models/chat.dart';

class InboxScreen extends HookWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = [
      'Received',
      'Accepted',
      'Contacts',
    ];

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Job Inbox'),
          bottom: TabBar(
            indicatorSize: TabBarIndicatorSize.tab,
            tabs: tabs.map((tab) => Tab(text: tab)).toList(),
          ),
        ),
        body: TabBarView(
          children: [
            _ReceivedTab(),
            _AcceptedTab(),
            _ContactsTab(),
          ],
        ),
      ),
    );
  }
}

class _ReceivedTab extends HookWidget {
  @override
  Widget build(BuildContext context) {
    final messages = useState([
      InboxMessage(
        id: '1',
        senderId: 'recruiter1',
        senderName: 'Sarah Johnson',
        senderImageUrl: 'https://via.placeholder.com/150',
        message: 'Hi! We have a Senior Flutter Developer position at TechCorp Solutions. Remote work, ₹15-25 LPA. Would you be interested?',
        sentAt: DateTime.now().subtract(const Duration(hours: 2)),
        status: MessageStatus.received,
      ),
      InboxMessage(
        id: '2',
        senderId: 'recruiter2',
        senderName: 'Mike Chen',
        senderImageUrl: 'https://via.placeholder.com/150',
        message: 'Hello! InnovateTech is hiring UI/UX Designers in Bengaluru. Salary: ₹12-18 LPA. Your profile looks perfect for this role!',
        sentAt: DateTime.now().subtract(const Duration(days: 1)),
        status: MessageStatus.received,
      ),
      InboxMessage(
        id: '3',
        senderId: 'recruiter3',
        senderName: 'Priya Sharma',
        senderImageUrl: 'https://via.placeholder.com/150',
        message: 'Product Manager opportunity at StartupXYZ in Mumbai. ₹18-30 LPA. Leading our SaaS platform development. Interested?',
        sentAt: DateTime.now().subtract(const Duration(days: 2)),
        status: MessageStatus.received,
      ),
    ]);

    void handleAccept(String messageId) {
      messages.value = messages.value
          .map((msg) {
            if (msg.id == messageId) {
              return InboxMessage(
                id: msg.id,
                senderId: msg.senderId,
                senderName: msg.senderName,
                senderImageUrl: msg.senderImageUrl,
                message: msg.message,
                sentAt: msg.sentAt,
                status: MessageStatus.accepted,
              );
            }
            return msg;
          })
          .where((msg) => msg.status == MessageStatus.received)
          .toList();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Job opportunity accepted!')),
      );
    }

    void handleReject(String messageId) {
      messages.value = messages.value
          .map((msg) {
            if (msg.id == messageId) {
              return InboxMessage(
                id: msg.id,
                senderId: msg.senderId,
                senderName: msg.senderName,
                senderImageUrl: msg.senderImageUrl,
                message: msg.message,
                sentAt: msg.sentAt,
                status: MessageStatus.rejected,
              );
            }
            return msg;
          })
          .where((msg) => msg.status == MessageStatus.received)
          .toList();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Job opportunity rejected!')),
      );
    }

    if (messages.value.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 64,
              color: Colors.grey,
            ),
            gap16,
            Text(
              'No new job opportunities',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: messages.value.length,
      separatorBuilder: (context, index) => gap16,
      itemBuilder: (context, index) {
        final message = messages.value[index];
        return _MessageCard(
          message: message,
          onAccept: () => handleAccept(message.id),
          onReject: () => handleReject(message.id),
        );
      },
    );
  }
}

class _AcceptedTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 64,
            color: Colors.grey,
          ),
          gap16,
          Text(
            'Job opportunities you\'ve accepted will appear here',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.contacts_outlined,
            size: 64,
            color: Colors.grey,
          ),
          gap16,
          Text(
            'Your contacts will appear here',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageCard extends StatelessWidget {
  const _MessageCard({
    required this.message,
    required this.onAccept,
    required this.onReject,
  });
  final InboxMessage message;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  String _formatTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${(difference.inDays / 7).floor()}w ago';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.theme.dividerColor,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User info row
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage(message.senderImageUrl),
                backgroundColor: Colors.grey[300],
              ),
              gap12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      message.senderName,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    gap4,
                    Text(
                      _formatTimeAgo(message.sentAt),
                      style: context.textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          gap16,

          // Message content
          Text(
            message.message,
            style: context.textTheme.bodyMedium?.copyWith(
              height: 1.4,
            ),
          ),
          gap20,

          // Action buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onReject,
                  icon: const Icon(
                    Icons.close,
                    size: 18,
                  ),
                  label: const Text('Reject'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red[600],
                    side: BorderSide(color: Colors.red[300]!),
                  ),
                ),
              ),
              gap12,
              Expanded(
                child: FilledButton.icon(
                  onPressed: onAccept,
                  icon: const Icon(
                    Icons.check,
                    size: 18,
                  ),
                  label: const Text('Accept'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
