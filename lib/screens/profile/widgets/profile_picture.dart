import 'dart:io';

import 'package:flutter/material.dart';

class ProfilePicture extends StatelessWidget {
  final double radius;
  final File? imageFile; // Local image file (picked or cached)
  final String? imageUrl; // Remote image url
  final VoidCallback? onEditPressed;
  final Color overlayColor;

  const ProfilePicture({
    Key? key,
    this.radius = 60,
    this.imageFile,
    this.imageUrl,
    this.onEditPressed,
    this.overlayColor = Colors.deepOrange,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget avatar;

    if (imageFile != null) {
      avatar = CircleAvatar(
        radius: radius,
        backgroundImage: FileImage(imageFile!),
        backgroundColor: overlayColor.withOpacity(0.2),
      );
    } else if (imageUrl != null && imageUrl!.isNotEmpty) {
      avatar = CircleAvatar(
        radius: radius,
        backgroundImage: NetworkImage(imageUrl!),
        backgroundColor: overlayColor.withOpacity(0.2),
      );
    } else {
      avatar = CircleAvatar(
        radius: radius,
        backgroundColor: overlayColor.withOpacity(0.3),
        child: Icon(
          Icons.person,
          size: radius * 1.1,
          color: overlayColor.withOpacity(0.8),
        ),
      );
    }

    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        avatar,
        if (onEditPressed != null)
          Positioned(
            bottom: 0,
            right: 4,
            child: GestureDetector(
              onTap: onEditPressed,
              child: Container(
                decoration: BoxDecoration(
                  color: overlayColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: overlayColor.withOpacity(0.6),
                      blurRadius: 8,
                      spreadRadius: 1,
                      offset: const Offset(0, 3),
                    )
                  ],
                ),
                padding: const EdgeInsets.all(8),
                child: const Icon(
                  Icons.camera_alt_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
