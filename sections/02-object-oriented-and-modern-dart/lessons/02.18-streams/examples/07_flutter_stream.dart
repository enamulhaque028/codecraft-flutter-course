StreamBuilder<List<Message>>(
  stream: chatRoom.messages,
  builder: (context, snapshot) {
    final messages = snapshot.data ?? [];
    return ListView(
      children: [for (final m in messages) MessageBubble(m)],
    );
  },
)
