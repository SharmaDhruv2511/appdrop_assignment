import 'package:flutter/material.dart';
import 'component_base.dart';

/// Model for text block component
/// Displays styled text with customizable properties
class TextComponent extends ComponentBase {
  final String value;
  final double size;
  final String? font;
  final FontWeight weight;
  final TextAlign align;

  TextComponent({
    required this.value,
    this.size = 16.0,
    this.font,
    this.weight = FontWeight.normal,
    this.align = TextAlign.left,
    super.padding,
  }) : super(type: 'text');

  factory TextComponent.fromJson(Map<String, dynamic> json) {
    return TextComponent(
      value: json['value'] as String? ?? '',
      size: (json['size'] as num?)?.toDouble() ?? 16.0,
      font: json['font'] as String?,
      weight: _parseFontWeight(json['weight'] as String?),
      align: _parseTextAlign(json['align'] as String?),
      padding: (json['padding'] as num?)?.toDouble(),
    );
  }

  static FontWeight _parseFontWeight(String? weight) {
    switch (weight?.toLowerCase()) {
      case 'bold':
        return FontWeight.bold;
      case 'light':
        return FontWeight.w300;
      case 'medium':
        return FontWeight.w500;
      case 'semibold':
        return FontWeight.w600;
      case 'extrabold':
        return FontWeight.w800;
      default:
        return FontWeight.normal;
    }
  }

  static TextAlign _parseTextAlign(String? align) {
    switch (align?.toLowerCase()) {
      case 'center':
        return TextAlign.center;
      case 'right':
        return TextAlign.right;
      case 'justify':
        return TextAlign.justify;
      default:
        return TextAlign.left;
    }
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'value': value,
      'size': size,
      if (font != null) 'font': font,
      'weight': _fontWeightToString(weight),
      'align': _textAlignToString(align),
      if (padding != null) 'padding': padding,
    };
  }

  String _fontWeightToString(FontWeight weight) {
    if (weight == FontWeight.bold) return 'bold';
    if (weight == FontWeight.w300) return 'light';
    if (weight == FontWeight.w500) return 'medium';
    if (weight == FontWeight.w600) return 'semibold';
    if (weight == FontWeight.w800) return 'extrabold';
    return 'normal';
  }

  String _textAlignToString(TextAlign align) {
    switch (align) {
      case TextAlign.center:
        return 'center';
      case TextAlign.right:
        return 'right';
      case TextAlign.justify:
        return 'justify';
      default:
        return 'left';
    }
  }
}
