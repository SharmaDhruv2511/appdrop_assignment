import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/grid_component.dart';

/// Widget that renders a grid component
/// Displays images in a responsive grid layout with configurable columns and spacing
class GridWidget extends StatelessWidget {
  final GridComponent component;

  const GridWidget({super.key, required this.component});

  @override
  Widget build(BuildContext context) {
    if (component.images.isEmpty) {
      return Container(
        padding: EdgeInsets.all(component.padding ?? 16),
        child: Center(
          child: Text(
            'No images available',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ),
      );
    }

    Widget grid = GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: component.columns,
        crossAxisSpacing: component.spacing,
        mainAxisSpacing: component.spacing,
        childAspectRatio: 1.0,
      ),
      itemCount: component.images.length,
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: component.images[index],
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
                size: 32,
                color: Colors.grey[600],
              ),
            ),
          ),
        );
      },
    );

    if (component.padding != null && component.padding! > 0) {
      return Padding(padding: EdgeInsets.all(component.padding!), child: grid);
    }

    return grid;
  }
}
