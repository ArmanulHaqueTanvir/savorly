import 'package:flutter/material.dart';

class FoodImage extends StatelessWidget {
  const FoodImage({
    required this.imageUrl,
    required this.width,
    required this.height,
    this.borderRadius = 14,
    super.key,
  });

  final String imageUrl;
  final double width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: imageUrl.isEmpty
          ? _placeholder(context)
          : Image.network(
              imageUrl,
              width: width,
              height: height,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  _placeholder(context),
            ),
    );
  }

  Widget _placeholder(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: Icon(
        Icons.restaurant,
        color: Theme.of(context).colorScheme.primary,
        size: 32,
      ),
    );
  }
}
