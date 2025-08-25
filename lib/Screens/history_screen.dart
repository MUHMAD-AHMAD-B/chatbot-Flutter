import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:idea_spark/Essentials/chatHistoryCard.dart';
import 'package:intl/intl.dart';
import 'package:idea_spark/Screens/viewChatHistory.dart';
import '../Essentials/colors.dart';
import '../Hive/chatHistory.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late Box<ChatHistory> _chatHistoryBox;

  @override
  void initState() {
    super.initState();
    _chatHistoryBox = Hive.box<ChatHistory>('chatHistory');
  }

  void _deleteChat(int index) {
    setState(() {
      _chatHistoryBox.deleteAt(index);
    });
  }

  void _viewChat(int index) {
    final chatHistory = _chatHistoryBox.getAt(index);
    if (chatHistory != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ViewChatScreen(messages: chatHistory.messages, chatName: chatHistory.chatName,), // Pass messages to ViewChatScreen
        ),
      );
    }
  }

  void _editChatName(int index) {
    final chatHistory = _chatHistoryBox.getAt(index);
    if (chatHistory != null) {
      TextEditingController nameController = TextEditingController(text: chatHistory.chatName);
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Edit Chat Name"),
            content: TextField(
              controller: nameController,
              decoration: const InputDecoration(hintText: "Enter new chat name"),
            ),
            actions: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                ),
                onPressed: () {
                  final newName = nameController.text.trim();
                  if (newName.isNotEmpty) {
                    final updated = ChatHistory(
                      chatName: newName,
                      lastUpdated: chatHistory.lastUpdated,
                      messages: chatHistory.messages,
                    );
                    _chatHistoryBox.putAt(index, updated);
                    Navigator.pop(context);
                  }
                },
                child:  Text("Save",style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                ),
                onPressed: () => Navigator.pop(context),
                child:  Text("Cancel",style: TextStyle(color: Theme.of(context).colorScheme.onPrimary)),
              ),
            ],
          );
        },
      );
    }
  }

  String _formatDate(DateTime date) {
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Theme.of(context).colorScheme.background,
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.textWhite),
        centerTitle: true,
        title: const Text(
          "History",
          style: TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.headerDark,
        elevation: 2,
      ),
      body: ValueListenableBuilder(
        valueListenable: _chatHistoryBox.listenable(),
        builder: (context, Box<ChatHistory> box, _) {
          if (box.isEmpty) {
            return  Center(child: Text("😊No chat history available.", style: TextStyle(color: Theme.of(context).colorScheme.primary,fontWeight: FontWeight.bold,fontSize: 20)));
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 16),
            itemCount: box.length,
            itemBuilder: (context, index) {
              final chatHistory = box.getAt(index);
              return GestureDetector(
                onTap: () => _viewChat(index),
                onLongPress: () => _editChatName(index),
                child: ChatHistoryCard(
                    chatName: chatHistory?.chatName ?? "Chat Name",
                    lastUpdated: _formatDate(chatHistory?.lastUpdated ?? DateTime.now()),
                    onDelete: (){
                      _deleteChat(index);
                    },),
              );
            },
          );
        },
      ),
    );
  }
}