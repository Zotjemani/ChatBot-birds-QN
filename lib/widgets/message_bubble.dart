import 'package:material_ui/material_ui.dart';

import '../models/message_model_local.dart';
import '../utils/chat_colors.dart';

class MessageBubble extends StatelessWidget {
  final Message message;

  const MessageBubble({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Align(
      alignment: message.isUser
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.82,
        ),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: message.isUser
              ? (isDark ? ChatColors.darkUserBubble : ChatColors.lightUserBubble)
              : (isDark ? ChatColors.darkAiBubble : ChatColors.lightAiBubble),
          borderRadius: BorderRadius.circular(18),
        ),
        child: SelectableText(
          message.text,
          style: TextStyle(
            color: message.isUser
                ? Colors.white
                : (isDark ? Colors.white : ChatColors.lightText),
            fontSize: 15,
            height: 1.5,
          ),
        ),
      ),
    );
  }
}