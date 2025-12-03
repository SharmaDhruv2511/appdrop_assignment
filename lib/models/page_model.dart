import 'component_base.dart';

/// Model representing a complete page with multiple components
class PageModel {
  final List<ComponentBase> components;

  PageModel({required this.components});

  factory PageModel.fromJson(Map<String, dynamic> json) {
    final pageData = json['page'] as Map<String, dynamic>?;
    final componentsList = pageData?['components'] as List<dynamic>? ?? [];

    final components = componentsList
        .map((componentJson) {
          if (componentJson is Map<String, dynamic>) {
            return ComponentBase.fromJson(componentJson);
          }
          return null;
        })
        .whereType<ComponentBase>()
        .toList();

    return PageModel(components: components);
  }

  Map<String, dynamic> toJson() {
    return {
      'page': {'components': components.map((c) => c.toJson()).toList()},
    };
  }
}
