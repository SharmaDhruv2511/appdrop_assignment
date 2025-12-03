import 'package:flutter/material.dart';
import '../models/text_component.dart';

/// Widget that renders a text block component
/// Displays styled text with customizable font, size, weight, and alignment
class TextBlockWidget extends StatelessWidget {
  final TextComponent component;

  const TextBlockWidget({super.key, required this.component});

  @override
  Widget build(BuildContext context) {
    Widget textBlock = Text(
      component.value,
      textAlign: component.align,
      style: TextStyle(
        fontSize: component.size,
        fontWeight: component.weight,
        fontFamily: component.font,
        height: 1.5,
        color: Colors.grey[900],
      ),
    );

    if (component.padding != null && component.padding! > 0) {
      return Padding(
        padding: EdgeInsets.all(component.padding!),
        child: textBlock,
      );
    }

    return textBlock;
  }
}
