import 'component_base.dart';

/// Model for grid component
/// Displays images in a responsive grid layout
class GridComponent extends ComponentBase {
  final List<String> images;
  final int columns;
  final double spacing;

  GridComponent({
    required this.images,
    this.columns = 2,
    this.spacing = 8.0,
    super.padding,
  }) : super(type: 'grid');

  factory GridComponent.fromJson(Map<String, dynamic> json) {
    final imagesList = json['images'] as List<dynamic>?;

    return GridComponent(
      images: imagesList?.map((e) => e.toString()).toList() ?? [],
      columns: json['columns'] as int? ?? 2,
      spacing: (json['spacing'] as num?)?.toDouble() ?? 8.0,
      padding: (json['padding'] as num?)?.toDouble(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'images': images,
      'columns': columns,
      'spacing': spacing,
      if (padding != null) 'padding': padding,
    };
  }
}
