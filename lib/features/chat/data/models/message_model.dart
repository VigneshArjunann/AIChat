
import 'package:chat/features/chat/domain/entity/message.dart';

class MessageModel extends Message {

  MessageModel({
    required super.id,
    required super.role,
    required super.content,
    required super.createdAt,
    required super.status,
  });

  factory MessageModel.fromMap(Map<String, dynamic> map, String id) {
    return MessageModel(
      id: id,
      role: map['role'],
      content: map['content'],
      createdAt: map['createdAt'].toDate(),
      status: map['status'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "role": role,
      "content": content,
      "createdAt": createdAt,
      "status": status
    };
  }
}