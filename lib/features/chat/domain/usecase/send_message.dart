import 'package:chat/features/chat/domain/entity/message.dart';
import 'package:chat/features/chat/domain/repository/chat_repository.dart';

class SendMessage {

  final ChatRepository repository;

  SendMessage(this.repository);

  Future<void> call(
    String conversationId,
    Message message,
  ) {
    return repository.sendMessage(conversationId, message);
  }
}

