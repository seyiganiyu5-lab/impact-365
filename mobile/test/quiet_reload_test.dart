import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impact365/widgets/common.dart';

import 'notifications_test.dart' as nt;

Widget page(Future<String> future) => nt.app(
  'fr',
  Scaffold(
    body: AsyncView<String>(future: future, builder: (_, data) => Text(data)),
  ),
);

void main() {
  testWidgets('coming back reloads without the skeleton', (t) async {
    await t.pumpWidget(page(Future.value('old')));
    await t.pump();
    expect(find.text('old'), findsOneWidget);

    // Quiet reload: the new data arrives as an already-complete future.
    await t.pumpWidget(page(SynchronousFuture('new')));
    expect(find.byType(Skeleton), findsNothing);
    expect(find.text('new'), findsOneWidget);
  });

  testWidgets('pull-to-refresh still shows the skeleton', (t) async {
    await t.pumpWidget(page(Future.value('old')));
    await t.pump();
    await t.pumpWidget(
      page(Future.delayed(const Duration(seconds: 1), () => 'new')),
    );
    expect(find.byType(Skeleton), findsOneWidget);
    await t.pump(const Duration(seconds: 1));
    await t.pump();
    expect(find.text('new'), findsOneWidget);
  });
}
