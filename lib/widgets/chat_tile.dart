
import 'package:flutter/material.dart';
import '../models/chat_model.dart';

class ChatTile extends StatelessWidget {
  final ChatModel chat;
  final VoidCallback onTap;
  const ChatTile({super.key, required this.chat, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final avatarRadius = width * 0.07; // responsive profile size
    final titleFont = width * 0.038;
    final subtitleFont = width * 0.033;
    final timeFont = width * 0.028;

    return InkWell(
      onTap: onTap,
      splashColor: Colors.orange.withOpacity(0.1),
      highlightColor: Colors.transparent,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: width * 0.02),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile with online dot
            Stack(
              children: [
                CircleAvatar(
                  radius: avatarRadius,
                  backgroundImage: NetworkImage(chat.image),
                ),
                if (chat.online)
                  Positioned(
                    right: 0,
                    bottom: 2,
                    child: Container(
                      width: width * 0.025,
                      height: width * 0.025,
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(width: width * 0.04),

            // Name + Message
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${chat.name}, ${chat.age}',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: titleFont,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: width * 0.01),
                  Text(
                    chat.lastMessage,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: subtitleFont,
                    ),
                  ),
                ],
              ),
            ),

            // Time
            Text(
              chat.lastMessageTime,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: timeFont,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
