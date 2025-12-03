import 'component_base.dart';

/// Model for video player component
/// Displays a video with playback controls
class VideoComponent extends ComponentBase {
  final String url;
  final bool autoPlay;
  final bool loop;
  final double height;

  VideoComponent({
    required this.url,
    this.autoPlay = false,
    this.loop = false,
    this.height = 200.0,
    super.padding,
  }) : super(type: 'video');

  factory VideoComponent.fromJson(Map<String, dynamic> json) {
    return VideoComponent(
      url: json['url'] as String? ?? '',
      autoPlay: json['autoPlay'] as bool? ?? false,
      loop: json['loop'] as bool? ?? false,
      height: (json['height'] as num?)?.toDouble() ?? 200.0,
      padding: (json['padding'] as num?)?.toDouble(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'url': url,
      'autoPlay': autoPlay,
      'loop': loop,
      'height': height,
      if (padding != null) 'padding': padding,
    };
  }
}
