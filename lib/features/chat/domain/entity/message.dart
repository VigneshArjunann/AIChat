class Message {

  final String id;
  final String role;
  final String content;
  final DateTime createdAt;
  final String status;

  Message({
    required this.id,
    required this.role,
    required this.content,
    required this.createdAt,
    required this.status,
  });
}