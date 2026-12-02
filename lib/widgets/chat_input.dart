import 'package:material_ui/material_ui.dart';
import '../utils/chat_colors.dart';

class ChatInput extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final bool isLoading;

  const ChatInput({
    super.key,
    required this.controller,
    required this.onSend,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    return Container(
      color: isDark
          ? ChatColors.darkAppBar
          : ChatColors.lightAppBar,
      padding: const EdgeInsets.all(12),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                minLines: 1,
                maxLines: 5,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => onSend(),
                style: TextStyle(
                  color: isDark
                      ? Colors.white
                      : ChatColors.lightText,
                ),
                decoration: InputDecoration(
                  hintText: 'Mulai Tanyakan...',
                  hintStyle: TextStyle(
                    color: isDark
                        ? Colors.white54
                        : Colors.black45,
                  ),
                  filled: true,
                  fillColor: isDark
                      ? ChatColors.darkInputBackground
                      : ChatColors.lightInputBackground,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 10),

            CircleAvatar(
              backgroundColor: ChatColors.accent,
              child: IconButton(
                onPressed: isLoading ? null : onSend,
                icon: const Icon(
                  Icons.send,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}