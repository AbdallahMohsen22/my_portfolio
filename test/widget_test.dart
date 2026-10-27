import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio/utils/project_utils.dart';

void main() {
  test('every project has an existing image and at least one store link', () {
    for (final p in projects) {
      expect(File(p.image).existsSync(), isTrue, reason: '${p.title} image');
      expect(
        p.iosLink != null || p.androidLink != null || p.webLink != null,
        isTrue,
        reason: '${p.title} has no link',
      );
    }
  });

  test('store links point at the right stores', () {
    for (final p in projects) {
      if (p.iosLink != null) {
        expect(p.iosLink, startsWith('https://apps.apple.com/'));
      }
      if (p.androidLink != null) {
        expect(p.androidLink,
            startsWith('https://play.google.com/store/apps/details?id='));
      }
    }
  });

  test('project titles are unique', () {
    final titles = projects.map((p) => p.title).toSet();
    expect(titles.length, projects.length);
  });
}
