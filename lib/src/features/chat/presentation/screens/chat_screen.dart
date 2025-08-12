import 'package:faker/faker.dart';
import 'package:intl/intl.dart';

import '../../../../../common_libs.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faker = Faker();
    final chats = List.generate(
      10,
      (index) => {
        'name': faker.person.name(),
        'message': faker.lorem.sentence(),
        'time': faker.date.dateTime(),
        'unread': faker.randomGenerator.integer(10),
        'image':
            'https://avatar.iran.liara.run/public/${faker.randomGenerator.integer(10)}',
      },
    );
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            floating: true,
            title: const Text('Chat'),
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(HugeIcons.strokeRoundedMoreVertical),
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(60),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: ShapeDecoration(
                  shape: RoundedSuperellipseBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: context.theme.dividerColor,
                    ),
                  ),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'Search by name...',
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: Icon(HugeIcons.strokeRoundedSearch01),
                    isDense: true,
                  ),
                ),
              ),
            ),
          ),
          SliverList.builder(
            itemCount: chats.length,
            itemBuilder: (context, index) {
              final chat = chats[index] as Map<String, dynamic>;
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(chat['image']! as String),
                ),
                title: Text(
                  chat['name']! as String,
                  style: context.textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  chat['message']! as String,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: Text(
                  DateFormat('hh:mm a').format(chat['time'] as DateTime),
                ),
                onTap: () {
                  context.pushNamed(
                    Routes.message.name,
                    queryParameters: {
                      'contactName': chat['name']! as String,
                      'contactImage': chat['image']! as String,
                    },
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
