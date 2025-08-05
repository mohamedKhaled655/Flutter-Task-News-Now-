

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../data/models/article_model.dart';

class CustomImage extends StatelessWidget {
  const CustomImage({
    super.key,
    required this.article,
  });

  final Article article;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(12),
      ),
      child: CachedNetworkImage(
        imageUrl: article.imageUrl ?? "",
        width: double.infinity,
        height: 180,
        fit: BoxFit.cover,
        placeholder: (context, url) => const SizedBox(
          height: 180,
          child: Center(child: CircularProgressIndicator()),
        ),
        errorWidget: (context, url, error) =>
            const Icon(Icons.broken_image, size: 80),
      ),
    );
  }
}
