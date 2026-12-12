import 'package:calorify/features/favorite_food/favorite_food.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('favorit bisa dicari untuk input cepat lalu dihapus', () {
    final catalog = FavoriteMealCatalog()
      ..add(FavoriteMeal(id: 'nasi', name: 'Nasi goreng', calories: 350))
      ..add(FavoriteMeal(id: 'ayam', name: 'Ayam bakar', calories: 280));

    final quick = catalog.findById('nasi');

    expect(quick?.name, 'Nasi goreng');
    expect(quick?.calories, 350);
    catalog.remove('nasi');
    expect(catalog.findById('nasi'), isNull);
    expect(catalog.meals, hasLength(1));
  });

  test(
    'menolak nama kosong, kalori negatif, id ganda, dan hapus yang tidak ada',
    () {
      final catalog = FavoriteMealCatalog()
        ..add(FavoriteMeal(id: 'nasi', name: 'Nasi', calories: 200));

      expect(
        () => FavoriteMeal(id: 'teh', name: '  ', calories: 0),
        throwsFormatException,
      );
      expect(
        () => FavoriteMeal(id: 'buruk', name: 'Gorengan', calories: -5),
        throwsFormatException,
      );
      expect(
        () => catalog.add(
          FavoriteMeal(id: 'nasi', name: 'Nasi uduk', calories: 400),
        ),
        throwsFormatException,
      );
      expect(() => catalog.remove('tidak-ada'), throwsFormatException);
    },
  );
}
