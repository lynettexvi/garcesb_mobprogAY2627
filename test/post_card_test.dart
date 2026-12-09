import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:garces_mobprog/screens/detail_screen.dart';
import 'package:garces_mobprog/widgets/post_card.dart';

void main() {
  testWidgets('opens post details and increments the like count', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(412, 715),
        builder: (_, _) => const MaterialApp(
          home: Scaffold(
            body: PostCard(
              userName: 'Example user',
              postContent: 'Example post',
              date: 'Today',
              numOfLikes: 4,
              numOfComments: 2,
              numOfShares: 1,
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Example post'));
    await tester.pumpAndSettle();

    expect(find.byType(DetailScreen), findsOneWidget);
    expect(find.text('4 likes'), findsOneWidget);

    await tester.tap(find.text('Like'));
    await tester.pump();

    expect(find.text('5 likes'), findsOneWidget);
  });
}
