import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:idea_spark/Essentials/colors.dart';
import 'package:idea_spark/Essentials/theme_provider.dart';
import 'package:idea_spark/Hive/chatHistory.dart';
import 'package:idea_spark/Hive/chatMessage.dart';
import 'package:idea_spark/Screens/chat_screen.dart';
import 'package:idea_spark/Screens/splash_screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ChatMessageAdapter());
  Hive.registerAdapter(ChatHistoryAdapter());
  await Hive.openBox<ChatHistory>('ChatHistory');
  await dotenv.load(fileName: ".env");
  runApp(ChangeNotifierProvider(create: (context)=>ThemeProvider(),
  child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      title: 'Idea Spark',
      debugShowCheckedModeBanner: false,
      theme: Provider.of<ThemeProvider>(context).themeData,
      home: SplashScreen(),
    );
  }
}
