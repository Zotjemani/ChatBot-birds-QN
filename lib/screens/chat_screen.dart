import 'package:material_ui/material_ui.dart';
import '../models/message_model_local.dart';
import '../services/api_service.dart';
import '../utils/chat_colors.dart';
import '../utils/chat_theme.dart';
import '../widgets/chat_app_bar.dart';
import '../widgets/chat_input.dart';
import '../widgets/chat_message_list.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Message> _messages = [];

  bool _isLoading = false;
  bool _isDarkMode = false;

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  Future<void> _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty || _isLoading) return;

    setState(() {
      _messages.add(Message(text: text, isUser: true));
      _isLoading = true;
      _controller.clear();
    });

    _scrollToBottom();

    try {
      final botResponse = await ApiService.sendQuestion(text);

      if (!mounted) return;

      setState(() {
        _messages.add(Message(text: botResponse.answer, isUser: false));
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _messages.add(
          Message(
            text: 'Terjadi kesalahan: $error',
            isUser: false,
          ),
        );
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        _scrollToBottom();
      }
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;

      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  void _clearChat() {
    if (_isLoading) return;

    setState(() {
      _messages.clear();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: _isDarkMode ? ChatTheme.dark : ChatTheme.light,
      child: Scaffold(
        backgroundColor: _isDarkMode
            ? ChatColors.darkBackground
            : ChatColors.lightBackground,
        appBar: ChatAppBar(
          onClear: _clearChat,
          onToggleTheme: _toggleTheme,
          isLoading: _isLoading,
          isDarkMode: _isDarkMode,
        ),
        body: Column(
          children: [
            Expanded(
              child: ChatMessageList(
                messages: _messages,
                isLoading: _isLoading,
                scrollController: _scrollController,
              ),
            ),
            ChatInput(
              controller: _controller,
              onSend: _sendMessage,
              isLoading: _isLoading,
            ),
          ],
        ),
      ),
    );
  }
}