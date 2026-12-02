import 'package:material_ui/material_ui.dart';
import '../utils/chat_colors.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onClear;
  final VoidCallback onToggleTheme;
  final bool isLoading;
  final bool isDarkMode;

  const ChatAppBar({
    super.key,
    required this.onClear,
    required this.onToggleTheme,
    this.isLoading = false,
    this.isDarkMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: isDarkMode
          ? ChatColors.darkAppBar
          : ChatColors.lightAppBar,
      foregroundColor: isDarkMode
          ? Colors.white
          : ChatColors.lightText,
      elevation: 0,
      title: const Row(
        children: [
          SizedBox(width: 4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Birds',
                style: TextStyle(fontSize: 17),
              ),
              Text(
                'Q&N Chat',
                style: TextStyle(
                  fontSize: 11,
                  color: ChatColors.accent,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        
        IconButton(
          onPressed: onToggleTheme,
          icon: Icon(
            isDarkMode ? Icons.light_mode : Icons.dark_mode,
          ),
          tooltip: isDarkMode ? 'Mode Cerah' : 'Mode Gelap',
        ),
              IconButton(
          onPressed: isLoading ? null : onClear,
          icon: const Icon(Icons.delete_outline),
          tooltip: 'Bersihkan percakapan',
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}