import 'package:flutter/material.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/carousel_component.dart';

/// Widget that renders a carousel component
/// Auto-playing image carousel with smooth transitions and indicators
class CarouselWidget extends StatelessWidget {
  final CarouselComponent component;

  const CarouselWidget({super.key, required this.component});

  @override
  Widget build(BuildContext context) {
    if (component.images.isEmpty) {
      return Container(
        height: component.height,
        color: Colors.grey[200],
        child: Center(
          child: Text(
            'No images available',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ),
      );
    }

    Widget carousel = Column(
      children: [
        FlutterCarousel(
          options: CarouselOptions(
            height: component.height,
            autoPlay: component.autoPlay,
            autoPlayInterval: const Duration(seconds: 3),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.easeInOutCubic,
            enlargeCenterPage: true,
            viewportFraction: 0.9,
          ),
          items: component.images.map((imageUrl) {
            return Builder(
              builder: (BuildContext context) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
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
                      color: Colors.grey[300],
                      child: Icon(
                        Icons.broken_image_outlined,
                        size: 48,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                );
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
      ],
    );

    if (component.padding != null && component.padding! > 0) {
      return Padding(
        padding: EdgeInsets.all(component.padding!),
        child: carousel,
      );
    }

    return carousel;
  }
}
