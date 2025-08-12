class Chat {}

// Inbox message model for received messages
class InboxMessage {
  const InboxMessage({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.senderImageUrl,
    required this.message,
    required this.sentAt,
    required this.status,
  });
  final String id;
  final String senderId;
  final String senderName;
  final String senderImageUrl;
  final String message;
  final DateTime sentAt;
  final MessageStatus status;
}

enum MessageStatus {
  received,
  accepted,
  rejected,
}

// Mock data for testing
final List<InboxMessage> mockInboxMessages = [
  InboxMessage(
    id: '1',
    senderId: 'user1',
    senderName: 'Sarah Johnson',
    senderImageUrl:
        'https://images.unsplash.com/photo-1494790108755-2616b9c32cd1?w=150&h=150&fit=crop&crop=face',
    message:
        "Hi! I'd like to connect with you for a potential collaboration opportunity.",
    sentAt: DateTime.now().subtract(const Duration(minutes: 30)),
    status: MessageStatus.received,
  ),
  InboxMessage(
    id: '2',
    senderId: 'user2',
    senderName: 'Michael Chen',
    senderImageUrl:
        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
    message:
        'Hello! I saw your profile and would love to discuss a business proposal.',
    sentAt: DateTime.now().subtract(const Duration(hours: 2)),
    status: MessageStatus.received,
  ),
  InboxMessage(
    id: '3',
    senderId: 'user3',
    senderName: 'Emily Rodriguez',
    senderImageUrl:
        'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face',
    message:
        "Hi there! I'm interested in your services. Can we schedule a call?",
    sentAt: DateTime.now().subtract(const Duration(hours: 5)),
    status: MessageStatus.received,
  ),
  InboxMessage(
    id: '4',
    senderId: 'user4',
    senderName: 'Alex Thompson',
    senderImageUrl:
        'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
    message: 'Hey! Would you be interested in a partnership opportunity?',
    sentAt: DateTime.now().subtract(const Duration(days: 1)),
    status: MessageStatus.received,
  ),
];
