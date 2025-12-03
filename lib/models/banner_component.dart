import 'component_base.dart';

/// Model for banner component
/// Displays a single image with customizable height, padding, and border radius
class BannerComponent extends ComponentBase {
  final String image;
  final double height;
  final double? radius;

  BannerComponent({
    required this.image,
    required this.height,
    super.padding,
    this.radius,
  }) : super(type: 'banner');

  factory BannerComponent.fromJson(Map<String, dynamic> json) {
    return BannerComponent(
      image: json['image'] as String? ?? '',
      height: (json['height'] as num?)?.toDouble() ?? 180.0,
      padding: (json['padding'] as num?)?.toDouble(),
      radius: (json['radius'] as num?)?.toDouble(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'image': image,
      'height': height,
      if (padding != null) 'padding': padding,
      if (radius != null) 'radius': radius,
    };
  }
}
