import 'package:chat/features/chat/data/datasource/chat_remote_datasource.dart';
import 'package:chat/features/chat/data/models/message_model.dart';
import 'package:chat/features/chat/domain/entity/message.dart';
import 'package:chat/features/chat/domain/repository/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {

  final ChatRemoteDatasource datasource;

  ChatRepositoryImpl(this.datasource);

  @override
  Future<void> sendMessage(
      String conversationId,
      Message message) {

    final model = MessageModel(
      id: message.id,
      role: message.role,
      content: message.content,
      createdAt: message.createdAt,
      status: message.status,
    );

    return datasource.sendMessage(
      conversationId,
      model,
    );
  }

  @override
  Stream<List<Message>> getMessages(
      String conversationId) {

    return datasource.getMessages(conversationId);
  }
}