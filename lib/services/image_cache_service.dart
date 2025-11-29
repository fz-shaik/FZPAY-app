import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ImageCacheService {
  // Preload important images to reduce loading time
  static void preloadImages(List<String> imageUrls) {
    for (var url in imageUrls) {
      if (url.isNotEmpty) {
        // Preload images into cache instead of evicting them
        CachedNetworkImage(
          imageUrl: url,
          width: 1,
          height: 1,
          fit: BoxFit.cover,
          placeholder: (context, url) => const SizedBox(),
          errorWidget: (context, url, error) => const SizedBox(),
        );
      }
    }
  }

  // Get cached network image with optimized settings
  static Widget getCachedImage({
    required String imageUrl,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    Widget Function(BuildContext, String)? placeholder,
    Widget Function(BuildContext, String, Object)? errorWidget,
  }) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      placeholder: placeholder ??
          (context, url) => Container(
                width: width,
                height: height,
                color: Colors.grey[300],
                child: const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF1E3A8A),
                  ),
                ),
              ),
      errorWidget: errorWidget ??
          (context, url, error) => Container(
                width: width,
                height: height,
                color: Colors.grey[300],
                child: Icon(
                  Icons.image_not_supported,
                  color: const Color(0xFF1E3A8A),
                ),
              ),
      fadeInDuration: const Duration(milliseconds: 300),
      fadeOutDuration: const Duration(milliseconds: 100),
      memCacheWidth: (width != null && width.isFinite) ? width.toInt() : null,
      memCacheHeight: (height != null && height.isFinite) ? height.toInt() : null,
    );
  }
}