import 'package:material_ui/material_ui.dart';
import '../utils/chat_colors.dart';

class EmptyChat extends StatelessWidget {
  const EmptyChat({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.chat_bubble,
            size: 64,
            color: Colors.blueAccent,
          ),
          const SizedBox(height: 16),
          Text(
            'Halo! Ada yang bisa saya bantu?',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : ChatColors.lightText,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Mulai tayakan pertayaan.',
            style: TextStyle(
              color: isDark ? Colors.white54 : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}