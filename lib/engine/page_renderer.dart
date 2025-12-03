import 'package:flutter/material.dart';
import '../models/page_model.dart';
import 'component_factory.dart';

/// Main page renderer that builds a scrollable list of components
/// Takes a PageModel and dynamically renders all components
class PageRenderer extends StatelessWidget {
  final PageModel pageModel;

  const PageRenderer({super.key, required this.pageModel});

  @override
  Widget build(BuildContext context) {
    if (pageModel.components.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_outlined, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No components to display',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: pageModel.components.length,
      itemBuilder: (context, index) {
        final component = pageModel.components[index];
        return ComponentFactory.createWidget(component);
      },
    );
  }
}
