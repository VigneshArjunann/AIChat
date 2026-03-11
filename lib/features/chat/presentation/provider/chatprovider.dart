
import 'package:chat/features/chat/data/datasource/chat_remote_datasource.dart';
import 'package:chat/features/chat/data/repository/chat_repository_impl.dart';
import 'package:chat/features/chat/domain/entity/message.dart';
import 'package:chat/features/chat/domain/repository/chat_repository.dart';
import 'package:chat/features/chat/presentation/controller/chatcontroller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

final firestoreProvider = Provider((ref) => FirebaseFirestore.instance);

final chatRemoteDatasourceProvider = Provider<ChatRemoteDatasource>((ref) {
  final firestore = ref.read(firestoreProvider);
  return ChatRemoteDatasourceImpl(firestore);
});

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  final datasource = ref.read(chatRemoteDatasourceProvider);
  return ChatRepositoryImpl(datasource);
});

final chatControllerProvider =
    StateNotifierProvider<ChatController, List<Message>>((ref) {
  final repository = ref.read(chatRepositoryProvider);

  Future<void> sendMsg(String conversationId, Message message) async {
    await repository.sendMessage(conversationId, message);
  }

  return ChatController(sendMsg: sendMsg);
});

final messagesStreamProvider =
    StreamProvider.family<List<Message>, String>((ref, conversationId) {
  final repository = ref.read(chatRepositoryProvider);
  return repository.getMessages(conversationId);
});