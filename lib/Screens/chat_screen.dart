import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:idea_spark/Essentials/theme_provider.dart';
import 'package:idea_spark/Hive/chatHistory.dart';
import 'package:idea_spark/Hive/chatMessage.dart';
import 'package:idea_spark/Screens/history_screen.dart';
import 'package:provider/provider.dart';
import '../Essentials/cohere_api_service.dart';
import '../Essentials/colors.dart';
import '../Essentials/messageCard.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with WidgetsBindingObserver{
  final TextEditingController _controller = TextEditingController();
  final List<ChatMessage> _messages = [];
  final List<ChatMessage> _storedMessages = [];
  bool _isLoading = false;
  bool _isDarkMode = true;
  bool _isNewChat = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _startNewChat();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused && !_isNewChat) {
      _storeChatHistory();
      print("App is Paused");
    }
  }

  void _startNewChat() {
    setState(() {
      _isNewChat = true;
    });
  }

  void _newChat() {
    _storeChatHistory();
    setState(() {
      _isNewChat = true;
      _messages.clear();
      _storedMessages.clear();
    });
  }

  void _sendMessage() async {
    FocusScope.of(context).unfocus();
    _isNewChat = false;
    final userPrompt = _controller.text.trim();
    if (userPrompt.isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(text: userPrompt, isUser:  true));
      _storedMessages.add(ChatMessage(text: userPrompt, isUser:  true));
      _controller.clear();
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 1));

    final aiResponse = await CohereService.generateIdeas(userPrompt);

    setState(() {
      _messages.add(ChatMessage(text: aiResponse, isUser:  false));
      _storedMessages.add(ChatMessage(text: aiResponse, isUser:  false));
      _isLoading = false;
    });
  }

  void _storeChatHistory() {
    final box = Hive.box<ChatHistory>("ChatHistory");
    final chatHistory = ChatHistory(
      messages: List.from(_storedMessages),
      lastUpdated: DateTime.now(),
      chatName: _generateName(),
    );
    box.add(chatHistory);
    print("Chat Stored");
  }

  String _generateName() {
    final now = DateTime.now();
    return "Chat on ${now.year}-${now.month}-${now.day} ${now.hour}:${now.minute}:${now.second}";
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          iconTheme: IconThemeData(color: AppColors.textWhite),
          centerTitle: true,
          title: const Text(
            "IdeaSpark AI",
            style: TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold),
          ),
          backgroundColor: AppColors.headerDark,
          elevation: 2,
        ),
        drawer: GestureDetector(
          onTap: FocusScope.of(context).unfocus,
          child: Drawer(
            backgroundColor: Theme.of(context).colorScheme.primary,
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(color: AppColors.headerDark),
                  child: Center(
                    child: Text(
                      "IdeaSpark Menu",
                      style: TextStyle(
                          color: AppColors.textWhite,
                          fontSize: 24,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.history, color: Theme.of(context).colorScheme.onPrimary),
                  title: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => HistoryScreen()));
                    },
                    child: Text("History", style: TextStyle(color: Theme.of(context).colorScheme.onPrimary)),
                  ),
                ),
                const Divider(color: Colors.grey),
                ListTile(
                  leading: Icon(Icons.chat, color: Theme.of(context).colorScheme.onPrimary),
                  title: GestureDetector(
                    onTap: _newChat,
                    child: Text("New Chat", style: TextStyle(color: Theme.of(context).colorScheme.onPrimary)),
                  ),
                ),
                const Divider(color: Colors.grey),
                ListTile(
                  leading: Icon(
                    _isDarkMode ? Icons.light_mode : Icons.dark_mode,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                  title: Text(
                    _isDarkMode ? "Switch to Light Mode" : "Switch to Dark Mode",
                    style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),
                  ),
                  onTap: (){
                    Provider.of<ThemeProvider>(context,listen: false).toggleTheme();
                  },
                ),
              ],
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              if (_isNewChat)
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.waving_hand, color: Colors.amberAccent, size: 48),
                          const SizedBox(height: 10),
                           Text(
                            "Start a new chat!",
                            style: TextStyle(color: Theme.of(context).colorScheme.primary, fontSize: 20),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                        itemCount: _messages.length,
                        itemBuilder: (context, index) {
                          return ChatMessageCard(
                            message: _messages[index].text,
                            isUser:  _messages[index].isUser ,
                          );
                        },
                      );
                    },
                  ),
                ),
              if (_isLoading)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:  [
                      CircularProgressIndicator(color: Theme.of(context).colorScheme.primary),
                      SizedBox(width: 10),
                      Text("Thinking...", style: TextStyle(color: Theme.of(context).colorScheme.primary)),
                    ],
                  ),
                ),
              Container(
                padding: const EdgeInsets.all(12),
                child: SafeArea(
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: AppColors.inputFill,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: TextField(
                              controller: _controller,
                              style: const TextStyle(color: AppColors.textBlack),
                              decoration: InputDecoration(
                                hintText: "Write your prompt...",
                                hintStyle: TextStyle(color: Colors.grey[600]),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      CircleAvatar(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        radius: 25,
                        child: IconButton(onPressed: _controller.text.isNotEmpty ? _sendMessage : null,
                        icon: Icon(Icons.send, color:Theme.of(context).colorScheme.onPrimary)),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}