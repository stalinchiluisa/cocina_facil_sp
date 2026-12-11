import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cocina_facil_sp/models/receta.dart';
import 'package:cocina_facil_sp/widgets/receta_card.dart';

void main() {
  test('Crear correctamente una receta', () {
    const receta = Receta(
      id: '1',
      nombre: 'Pizza italiana',
      categoria: 'Pasta',
    );

    expect(receta.id, '1');
    expect(receta.nombre, 'Pizza italiana');
    expect(receta.categoria, 'Pasta');
  });

  test('Convertir datos JSON en una receta', () {
    final receta = Receta.fromJson({
      'idMeal': '100',
      'strMeal': 'Chicken Handi',
      'strCategory': 'Chicken',
      'strArea': 'India',
      'strIngredient1': 'Chicken',
      'strMeasure1': '1 kg',
    });

    expect(receta.nombre, 'Chicken Handi');
    expect(receta.origen, 'India');
    expect(receta.ingredientes, contains('1 kg Chicken'));
  });

  test('Controlar correctamente los valores nulos', () {
    final receta = Receta.fromJson({
      'idMeal': '200',
      'strMeal': 'Receta de prueba',
      'strCategory': null,
      'strMealThumb': null,
      'strArea': null,
      'strInstructions': null,
    });

    expect(receta.categoria, 'Sin categoría');
    expect(receta.imagen, isNull);
    expect(receta.origen, isNull);
    expect(receta.ingredientes, isEmpty);
  });

  testWidgets('Mostrar correctamente una tarjeta de receta', (
    WidgetTester tester,
  ) async {
    const receta = Receta(
      id: '300',
      nombre: 'Pizza italiana',
      categoria: 'Pasta',
      origen: 'Italia',
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: RecetaCard(receta: receta)),
      ),
    );

    expect(find.text('Pizza italiana'), findsOneWidget);
    expect(find.text('Italia'), findsOneWidget);
    expect(find.text('Pasta'), findsOneWidget);
    expect(find.byIcon(Icons.restaurant), findsOneWidget);
  });
}
