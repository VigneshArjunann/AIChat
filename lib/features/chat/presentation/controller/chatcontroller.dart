import 'package:chat/features/chat/domain/entity/message.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


typedef SendMessage = Future<void> Function(String conversationId, Message message);

class ChatController extends StateNotifier<List<Message>> {
  final SendMessage sendMsg;

  ChatController({required this.sendMsg}) : super([]);

  Future<void> sendMessage(String content, String conversationId) async {
    if (content.trim().isEmpty) return;

    final userMessage = Message(
      id: conversationId,
      role: 'user',
      content: content,
      createdAt: DateTime.now(),
      status: 'sent',
    );

    state = [userMessage, ...state];
    await sendMsg(conversationId, userMessage);

    Future.delayed(const Duration(milliseconds: 500), () async {
      final aiMessage = Message(
        id: 'ai',
        role: 'assistant',
        content: "AI says: I received your message '$content'",
        createdAt: DateTime.now(),
        status: 'sent',
      );

      state = [aiMessage, ...state];
      await sendMsg(conversationId, aiMessage);
    });
  }
}