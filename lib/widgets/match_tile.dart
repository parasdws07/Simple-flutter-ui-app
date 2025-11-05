
import 'package:flutter/material.dart';
import '../models/chat_model.dart';

class MatchTile extends StatelessWidget {
  final MatchModel m;
  const MatchTile({super.key, required this.m});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    //  Responsive sizes
    final avatarRadius = width * 0.085; 
    final nameFontSize = width * 0.032;
    final ageFontSize = width * 0.028;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Profile Image
        CircleAvatar(
          radius: avatarRadius,
          backgroundColor: Colors.grey.shade100,
          backgroundImage: NetworkImage(m.image),
        ),
        SizedBox(height: width * 0.015),

        // Name
        SizedBox(
          width: avatarRadius * 2.2,
          child: Text(
            m.name,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: nameFontSize,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        // Age
        Text(
          '${m.age}',
          style: TextStyle(
            fontSize: ageFontSize,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}
