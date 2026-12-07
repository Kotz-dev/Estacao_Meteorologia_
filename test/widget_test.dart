import 'package:estacao_meteorologica/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('valida, cadastra, edita e exclui um registro', (tester) async {
    await tester.pumpWidget(const EstacaoApp());

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, '   ');
    await tester.tap(find.text('Salvar'));
    await tester.pump();
    expect(find.text('Campo obrigatório'), findsNWidgets(3));

    final campos = find.byType(TextFormField);
    await tester.enterText(campos.at(0), 'Temperatura');
    await tester.enterText(campos.at(1), '12/05');
    await tester.enterText(campos.at(2), 'Norte');
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();
    expect(find.text('Temperatura'), findsOneWidget);
    expect(find.text('Data: 12/05\nLocal: Norte'), findsOneWidget);

    await tester.tap(find.text('Temperatura'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Umidade');
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();
    expect(find.text('Umidade'), findsOneWidget);
    expect(find.text('Temperatura'), findsNothing);
    expect(find.byType(ListTile), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pump();
    expect(find.byType(ListTile), findsNothing);
  });
}
