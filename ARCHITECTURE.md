# Architecture Documentation

## Overview

The Flutter Widget Rendering Engine is built on a clean, modular architecture that separates concerns into distinct layers:

1. **Models Layer**: Data structures and JSON parsing
2. **Widgets Layer**: Reusable UI components
3. **Engine Layer**: Component factory and page renderer
4. **Application Layer**: Screens and app configuration

## Architecture Diagram

```mermaid
graph TB
    subgraph "Data Flow"
        A[JSON Input] --> B[PageModel Parser]
        B --> C[List of ComponentBase]
        C --> D[ComponentFactory]
    end
    
    subgraph "Component Mapping"
        D --> E1[BannerComponent → BannerWidget]
        D --> E2[CarouselComponent → CarouselWidget]
        D --> E3[GridComponent → GridWidget]
        D --> E4[VideoComponent → VideoWidget]
        D --> E5[TextComponent → TextBlockWidget]
    end
    
    subgraph "Rendering"
        E1 --> F[PageRenderer]
        E2 --> F
        E3 --> F
        E4 --> F
        E5 --> F
        F --> G[Scrollable UI]
    end
```

## Layer Details

### 1. Models Layer

**Purpose**: Define data structures and handle JSON serialization/deserialization

**Key Classes**:
- `ComponentBase`: Abstract base class for all components
- `BannerComponent`, `CarouselComponent`, etc.: Concrete component models
- `PageModel`: Container for page components

**Responsibilities**:
- Parse JSON into type-safe Dart objects
- Validate data and provide defaults
- Serialize back to JSON

**Design Pattern**: Factory Method (in `ComponentBase.fromJson()`)

### 2. Widgets Layer

**Purpose**: Render UI components based on model data

**Key Classes**:
- `BannerWidget`: Renders cached network images
- `CarouselWidget`: Auto-playing carousel with indicators
- `GridWidget`: Responsive grid layout
- `VideoWidget`: Video player with controls
- `TextBlockWidget`: Styled text display

**Responsibilities**:
- Display data from models
- Handle loading states
- Manage error states
- Apply styling and animations

**Design Pattern**: Composition (widgets composed of Flutter primitives)

### 3. Engine Layer

**Purpose**: Map components to widgets and orchestrate rendering

**Key Classes**:
- `ComponentFactory`: Maps component types to widget instances
- `PageRenderer`: Builds scrollable list of components

**Responsibilities**:
- Dynamic widget creation based on type
- Error handling for unknown types
- Efficient list rendering

**Design Pattern**: Factory Pattern

### 4. Application Layer

**Purpose**: Application configuration and screens

**Key Classes**:
- `WidgetRenderingEngineApp`: Main app with theme
- `DynamicPageScreen`: Screen that loads and displays JSON

**Responsibilities**:
- App initialization
- Theme configuration
- JSON loading
- User interaction handling

## Data Flow

### JSON to UI Flow

```
1. JSON File/String
   ↓
2. PageModel.fromJson()
   ↓
3. List<ComponentBase>
   ↓
4. ComponentFactory.createWidget()
   ↓
5. Widget instances
   ↓
6. PageRenderer (ListView)
   ↓
7. Rendered UI
```

### Component Creation Flow

```
1. JSON object with "type" field
   ↓
2. ComponentBase.fromJson() reads type
   ↓
3. Switch on type string
   ↓
4. Call specific component's fromJson()
   ↓
5. Return typed component instance
```

## Design Patterns

### 1. Factory Pattern
- **Where**: `ComponentBase.fromJson()`, `ComponentFactory`
- **Why**: Create different component types based on runtime data
- **Benefit**: Extensible without modifying existing code

### 2. Strategy Pattern
- **Where**: Each widget implements its own rendering strategy
- **Why**: Different components need different rendering logic
- **Benefit**: Encapsulation of component-specific behavior

### 3. Composition
- **Where**: All widgets composed of Flutter primitives
- **Why**: Reuse existing Flutter widgets
- **Benefit**: Leverage Flutter's optimization and features

## Extensibility

### Adding New Component Types

The architecture is designed for easy extension:

1. **Add Model**: Create new class extending `ComponentBase`
2. **Add Widget**: Create new widget consuming the model
3. **Register Type**: Add case in `ComponentBase.fromJson()`
4. **Register Factory**: Add mapping in `ComponentFactory`

No existing code needs modification!

### Example: Adding a Button Component

```dart
// 1. Model
class ButtonComponent extends ComponentBase {
  final String label;
  final String action;
  
  ButtonComponent({required this.label, required this.action})
    : super(type: 'button');
  
  factory ButtonComponent.fromJson(Map<String, dynamic> json) {
    return ButtonComponent(
      label: json['label'] as String,
      action: json['action'] as String,
    );
  }
  
  @override
  Map<String, dynamic> toJson() => {
    'type': type,
    'label': label,
    'action': action,
  };
}

// 2. Widget
class ButtonWidget extends StatelessWidget {
  final ButtonComponent component;
  
  const ButtonWidget({required this.component});
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => _handleAction(component.action),
      child: Text(component.label),
    );
  }
}

// 3. Register in ComponentBase.fromJson()
case 'button':
  return ButtonComponent.fromJson(json);

// 4. Register in ComponentFactory
if (component is ButtonComponent) {
  return ButtonWidget(component: component);
}
```

## Error Handling Strategy

### 1. JSON Parsing Errors
- **Strategy**: Provide sensible defaults
- **Example**: Missing height defaults to 180.0
- **Benefit**: Graceful degradation

### 2. Network Errors
- **Strategy**: Show placeholder/error widget
- **Example**: Broken image icon for failed image loads
- **Benefit**: User-friendly error states

### 3. Unknown Component Types
- **Strategy**: Render error widget with type info
- **Example**: Red box with "Unknown Component Type"
- **Benefit**: Debugging aid, doesn't crash app

## Performance Considerations

### 1. Image Caching
- **Implementation**: `cached_network_image` package
- **Benefit**: Reduces network requests, faster loading

### 2. Lazy Loading
- **Implementation**: `ListView.builder` in `PageRenderer`
- **Benefit**: Only renders visible components

### 3. Stateless Widgets
- **Implementation**: Most widgets are stateless
- **Benefit**: Better performance, easier testing

## Testing Strategy

### 1. Unit Tests
- **Target**: Model JSON parsing
- **Coverage**: All component types, edge cases
- **Location**: `test/models/`

### 2. Widget Tests
- **Target**: Widget rendering
- **Coverage**: Component properties, styling
- **Location**: `test/widgets/`

### 3. Integration Tests
- **Target**: End-to-end flow
- **Coverage**: JSON → UI rendering
- **Future Enhancement**

## Assumptions

1. **Network Availability**: Images/videos are accessible URLs
2. **JSON Structure**: Follows documented schema
3. **Flutter Version**: 3.0+ with Material 3 support
4. **Platform**: Cross-platform (iOS, Android, Web)

## Future Architecture Enhancements

1. **State Management**: Add Provider/Riverpod for complex state
2. **Dependency Injection**: Use get_it for better testability
3. **Repository Pattern**: Abstract data sources
4. **BLoC Pattern**: For complex business logic
5. **Code Generation**: Use json_serializable for models
