
import 'package:chat/features/chat/domain/entity/message.dart';

abstract class ChatRepository {

  Future<void> sendMessage(
    String conversationId,
    Message message,
  );

  Stream<List<Message>> getMessages(
    String conversationId,
  );
}