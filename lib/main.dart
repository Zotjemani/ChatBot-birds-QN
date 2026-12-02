import 'package:material_ui/material_ui.dart';
import 'screens/chat_screen.dart';
import 'utils/chat_theme.dart';

void main() {
  runApp(const ChatBotApp());
}

class ChatBotApp extends StatelessWidget {
  const ChatBotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ChatTheme.light,
      darkTheme: ChatTheme.dark,

      themeMode: ThemeMode.system,

      home: const ChatScreen(),
    );
  }
}