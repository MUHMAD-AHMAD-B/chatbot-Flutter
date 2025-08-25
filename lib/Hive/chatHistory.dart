import 'package:hive/hive.dart';

import 'chatMessage.dart';

part 'chatHistory.g.dart';
@HiveType(typeId: 1)
class ChatHistory {
  @HiveField(0)
  final List<ChatMessage> messages;

  @HiveField(1)
  final DateTime lastUpdated;

  @HiveField(2)
   late final String chatName;

  ChatHistory({
    required this.messages,
    required this.lastUpdated,
    required this.chatName,
  });
}