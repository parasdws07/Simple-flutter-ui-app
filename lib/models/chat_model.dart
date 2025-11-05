
class MatchModel {
  final String name;
  final int age;
  final String image;

  MatchModel({
    required this.name,
    required this.age,
    required this.image,
  });

  factory MatchModel.fromJson(Map<String, dynamic> j) {
    return MatchModel(
      name: j['name'] ?? '',
      age: j['age'] ?? 0,
      image: j['image'] ?? '',
    );
  }
}

class ChatModel {
  final String name;
  final int age;
  final String image;
  final String lastMessage;
  final String lastMessageTime;
  final bool online;

  ChatModel({
    required this.name,
    required this.age,
    required this.image,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.online,
  });

  factory ChatModel.fromJson(Map<String, dynamic> j) {
    return ChatModel(
      name: j['name'] ?? '',
      age: j['age'] ?? 0,
      image: j['image'] ?? '',
      lastMessage: j['last_message'] ?? j['lastMessage'] ?? '',
      lastMessageTime: j['last_message_time'] ?? j['lastMessageTime'] ?? '',
      online: j['online'] ?? false,
    );
  }
}
