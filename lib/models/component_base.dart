// Import statements for component types
import 'banner_component.dart';
import 'carousel_component.dart';
import 'grid_component.dart';
import 'video_component.dart';
import 'text_component.dart';
import 'product_grid_component.dart';

/// Base class for all component types
/// Contains common properties shared across components
abstract class ComponentBase {
  final String type;
  final double? padding;

  ComponentBase({required this.type, this.padding});

  /// Factory method to create appropriate component from JSON
  static ComponentBase? fromJson(Map<String, dynamic> json) {
    final type = json['type'] as String?;

    if (type == null) return null;

    switch (type) {
      case 'banner':
        return BannerComponent.fromJson(json);
      case 'carousel':
        return CarouselComponent.fromJson(json);
      case 'grid':
        return GridComponent.fromJson(json);
      case 'video':
        return VideoComponent.fromJson(json);
      case 'text':
        return TextComponent.fromJson(json);
      case 'product_grid':
        return ProductGridComponent.fromJson(json);
      default:
        return null;
    }
  }

  Map<String, dynamic> toJson();
}
