import 'component_base.dart';

/// Model for carousel component
/// Displays a sliding carousel of images with auto-play capability
class CarouselComponent extends ComponentBase {
  final List<String> images;
  final double height;
  final bool autoPlay;

  CarouselComponent({
    required this.images,
    required this.height,
    this.autoPlay = false,
    super.padding,
  }) : super(type: 'carousel');

  factory CarouselComponent.fromJson(Map<String, dynamic> json) {
    final imagesList = json['images'] as List<dynamic>?;

    return CarouselComponent(
      images: imagesList?.map((e) => e.toString()).toList() ?? [],
      height: (json['height'] as num?)?.toDouble() ?? 220.0,
      autoPlay: json['autoPlay'] as bool? ?? false,
      padding: (json['padding'] as num?)?.toDouble(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'images': images,
      'height': height,
      'autoPlay': autoPlay,
      if (padding != null) 'padding': padding,
    };
  }
}
