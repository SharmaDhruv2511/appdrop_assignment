import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appdrop/models/component_base.dart';
import 'package:appdrop/models/banner_component.dart';
import 'package:appdrop/models/carousel_component.dart';
import 'package:appdrop/models/grid_component.dart';
import 'package:appdrop/models/video_component.dart';
import 'package:appdrop/models/text_component.dart';
import 'package:appdrop/models/page_model.dart';

void main() {
  group('BannerComponent', () {
    test('should parse from JSON correctly', () {
      final json = {
        'type': 'banner',
        'image': 'https://example.com/image.png',
        'height': 200.0,
        'padding': 16.0,
        'radius': 12.0,
      };

      final component = BannerComponent.fromJson(json);

      expect(component.type, 'banner');
      expect(component.image, 'https://example.com/image.png');
      expect(component.height, 200.0);
      expect(component.padding, 16.0);
      expect(component.radius, 12.0);
    });

    test('should use default values when fields are missing', () {
      final json = {'type': 'banner'};
      final component = BannerComponent.fromJson(json);

      expect(component.image, '');
      expect(component.height, 180.0);
      expect(component.padding, null);
      expect(component.radius, null);
    });
  });

  group('CarouselComponent', () {
    test('should parse from JSON correctly', () {
      final json = {
        'type': 'carousel',
        'images': ['img1.png', 'img2.png'],
        'height': 220.0,
        'autoPlay': true,
        'padding': 12.0,
      };

      final component = CarouselComponent.fromJson(json);

      expect(component.type, 'carousel');
      expect(component.images, ['img1.png', 'img2.png']);
      expect(component.height, 220.0);
      expect(component.autoPlay, true);
      expect(component.padding, 12.0);
    });
  });

  group('GridComponent', () {
    test('should parse from JSON correctly', () {
      final json = {
        'type': 'grid',
        'images': ['img1.png', 'img2.png', 'img3.png'],
        'columns': 3,
        'spacing': 8.0,
        'padding': 16.0,
      };

      final component = GridComponent.fromJson(json);

      expect(component.type, 'grid');
      expect(component.images.length, 3);
      expect(component.columns, 3);
      expect(component.spacing, 8.0);
      expect(component.padding, 16.0);
    });
  });

  group('VideoComponent', () {
    test('should parse from JSON correctly', () {
      final json = {
        'type': 'video',
        'url': 'https://example.com/video.mp4',
        'autoPlay': false,
        'loop': true,
        'height': 250.0,
        'padding': 16.0,
      };

      final component = VideoComponent.fromJson(json);

      expect(component.type, 'video');
      expect(component.url, 'https://example.com/video.mp4');
      expect(component.autoPlay, false);
      expect(component.loop, true);
      expect(component.height, 250.0);
      expect(component.padding, 16.0);
    });
  });

  group('TextComponent', () {
    test('should parse from JSON correctly', () {
      final json = {
        'type': 'text',
        'value': 'Hello World',
        'size': 20.0,
        'font': 'Roboto',
        'weight': 'bold',
        'align': 'center',
        'padding': 16.0,
      };

      final component = TextComponent.fromJson(json);

      expect(component.type, 'text');
      expect(component.value, 'Hello World');
      expect(component.size, 20.0);
      expect(component.font, 'Roboto');
      expect(component.align, TextAlign.center);
      expect(component.padding, 16.0);
    });
  });

  group('ComponentBase Factory', () {
    test('should create correct component from type', () {
      final bannerJson = {'type': 'banner', 'image': 'test.png', 'height': 100};
      final component = ComponentBase.fromJson(bannerJson);

      expect(component, isA<BannerComponent>());
      expect(component?.type, 'banner');
    });

    test('should return null for unknown type', () {
      final json = {'type': 'unknown'};
      final component = ComponentBase.fromJson(json);

      expect(component, null);
    });
  });

  group('PageModel', () {
    test('should parse complete page from JSON', () {
      final json = {
        'page': {
          'components': [
            {'type': 'banner', 'image': 'img1.png', 'height': 200},
            {'type': 'text', 'value': 'Hello', 'size': 16},
          ],
        },
      };

      final pageModel = PageModel.fromJson(json);

      expect(pageModel.components.length, 2);
      expect(pageModel.components[0], isA<BannerComponent>());
      expect(pageModel.components[1], isA<TextComponent>());
    });

    test('should handle empty components list', () {
      final json = {
        'page': {'components': []},
      };

      final pageModel = PageModel.fromJson(json);

      expect(pageModel.components.length, 0);
    });

    test('should filter out invalid components', () {
      final json = {
        'page': {
          'components': [
            {'type': 'banner', 'image': 'img1.png', 'height': 200},
            {'type': 'invalid'},
            {'type': 'text', 'value': 'Hello', 'size': 16},
          ],
        },
      };

      final pageModel = PageModel.fromJson(json);

      expect(pageModel.components.length, 2);
    });
  });
}
