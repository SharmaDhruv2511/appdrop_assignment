import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/banner_component.dart';

/// Widget that renders a banner component
/// Displays an image with customizable height, padding, and border radius
class BannerWidget extends StatelessWidget {
  final BannerComponent component;

  const BannerWidget({super.key, required this.component});

  @override
  Widget build(BuildContext context) {
    Widget banner = ClipRRect(
      borderRadius: BorderRadius.circular(component.radius ?? 0),
      child: CachedNetworkImage(
        imageUrl: component.image,
        height: component.height,
        width: double.infinity,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          height: component.height,
          color: Colors.grey[200],
          child: Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).primaryColor,
              ),
            ),
          ),
        ),
        errorWidget: (context, url, error) => Container(
          height: component.height,
          color: Colors.grey[300],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.broken_image_outlined,
                size: 48,
                color: Colors.grey[600],
              ),
              const SizedBox(height: 8),
              Text(
                'Failed to load image',
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );

    if (component.padding != null && component.padding! > 0) {
      return Padding(
        padding: EdgeInsets.all(component.padding!),
        child: banner,
      );
    }

    return banner;
  }
}
