import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/category.dart';

void main() {
  test('Category.fromJson reads category identity and image', () {
    final category = Category.fromJson({
      'idCategory': '1',
      'strCategory': 'Beef',
      'strCategoryThumb': 'https://example.test/beef.png',
      'strCategoryDescription': 'Beef dishes',
    });

    expect(category.id, '1');
    expect(category.name, 'Beef');
    expect(category.thumbnail, 'https://example.test/beef.png');
    expect(category.description, 'Beef dishes');
  });
}
