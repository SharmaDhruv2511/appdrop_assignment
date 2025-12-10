import 'package:flutter/material.dart';
import '../models/component_base.dart';
import '../models/banner_component.dart';
import '../models/carousel_component.dart';
import '../models/grid_component.dart';
import '../models/video_component.dart';
import '../models/text_component.dart';
import '../models/product_grid_component.dart';
import '../widgets/banner_widget.dart';
import '../widgets/carousel_widget.dart';
import '../widgets/grid_widget.dart';
import '../widgets/video_widget.dart';
import '../widgets/text_widget.dart';
import '../widgets/product_grid_widget.dart';

/// Factory class that maps component types to their corresponding widgets
/// Uses the factory pattern to dynamically create widgets based on component type
class ComponentFactory {
  /// Creates a widget from a component model
  /// Returns an error widget if the component type is unknown
  static Widget createWidget(ComponentBase component) {
    if (component is BannerComponent) {
      return BannerWidget(component: component);
    } else if (component is CarouselComponent) {
      return CarouselWidget(component: component);
    } else if (component is GridComponent) {
      return GridWidget(component: component);
    } else if (component is VideoComponent) {
      return VideoWidget(component: component);
    } else if (component is TextComponent) {
      return TextBlockWidget(component: component);
    } else if (component is ProductGridComponent) {
      return ProductGridWidget(component: component);
    } else {
      return _buildErrorWidget(component.type);
    }
  }

  /// Builds an error widget for unknown component types
  static Widget _buildErrorWidget(String type) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.red[50],
        border: Border.all(color: Colors.red[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: Colors.red[700]),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Unknown Component Type',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.red[900],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Component type "$type" is not supported',
                  style: TextStyle(fontSize: 12, color: Colors.red[700]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
