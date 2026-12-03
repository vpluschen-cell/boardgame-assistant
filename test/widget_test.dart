import 'package:boardgame_assistant/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Boardgame Assistant shell renders home page',
      (WidgetTester tester) async {
    await tester.pumpWidget(const BoardgameAssistantApp());

    expect(find.text('桌游助手'), findsWidgets);
    expect(find.text('规划模块'), findsOneWidget);
    expect(find.text('骰子与抽签'), findsOneWidget);
    expect(find.text('计分板'), findsOneWidget);
  });
}
