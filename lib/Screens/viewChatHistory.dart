import 'package:flutter/material.dart';
import 'package:idea_spark/Hive/chatMessage.dart';
import '../Essentials/colors.dart';
import '../Essentials/messageCard.dart';

class ViewChatScreen extends StatelessWidget {
  final List<ChatMessage> messages;
  final String chatName;

  const ViewChatScreen({super.key, required this.messages, required this.chatName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.textWhite),
        centerTitle: true,
        title:  Text(
          chatName,
          style: TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold,fontSize: 16),
        ),
        backgroundColor: AppColors.headerDark,
        elevation: 2,
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
          itemCount: messages.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4), // Add vertical padding for better spacing
              child: ChatMessageCard(
                message: messages[index].text,
                isUser:  messages[index].isUser ,
              ),
            );
          },
        ),
      ),
    );
  }
}