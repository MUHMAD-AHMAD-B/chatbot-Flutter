import 'package:flutter/material.dart';
import '../Essentials/colors.dart';

class ChatHistoryCard extends StatelessWidget {
  final String chatName;
  final String lastUpdated;
  final VoidCallback onDelete;

  const ChatHistoryCard({
    Key? key,
    required this.chatName,
    required this.lastUpdated,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.inputFill,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
      child: ListTile(
        title: Text(
          chatName,
          style: TextStyle(color: AppColors.textBlack,fontSize: 15),
        ),
        subtitle: Text(
          lastUpdated,
          style: TextStyle(color: Colors.grey.shade600),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}