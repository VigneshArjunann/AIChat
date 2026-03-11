import 'package:chat/features/chat/data/models/message_model.dart';
import 'package:chat/features/chat/domain/entity/message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';



abstract class ChatRemoteDatasource {
  Future<void> sendMessage(String conversationId, MessageModel message);
  Stream<List<Message>> getMessages(String conversationId);
}

class ChatRemoteDatasourceImpl implements ChatRemoteDatasource {
  final FirebaseFirestore firestore;

  ChatRemoteDatasourceImpl(this.firestore);

  @override
  Future<void> sendMessage(String conversationId, MessageModel message) async {
    await firestore
        .collection('conversations')
        .doc(conversationId)
        .collection('messages')
        .add(message.toMap());
  }

  @override
  Stream<List<Message>> getMessages(String conversationId) {
    return firestore
        .collection('conversations')
        .doc(conversationId)
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => MessageModel.fromMap(doc.data(), doc.id))
            .toList());
  }
}

// class ChatRemoteDatasource {

//   final FirebaseFirestore firestore;

//   ChatRemoteDatasource(this.firestore);

//   Future<void> sendMessage(
//       String conversationId,
//       MessageModel message) async {

//     await firestore
//         .collection("conversations")
//         .doc(conversationId)
//         .collection("messages")
//         .doc(message.id)
//         .set(message.toMap());
//   }

//   Stream<List<MessageModel>> getMessages(
//       String conversationId) {

//     return firestore
//         .collection("conversations")
//         .doc(conversationId)
//         .collection("messages")
//         .orderBy("createdAt")
//         .snapshots()
//         .map((snapshot) =>
//             snapshot.docs.map((doc) {
//               return MessageModel.fromMap(
//                 doc.data(),
//                 doc.id,
//               );
//             }).toList());
//   }
// }