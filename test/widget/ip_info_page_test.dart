import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_demo_book/features/ip_info/presentation/ip_info_bloc.dart';
import 'package:flutter_demo_book/features/ip_info/presentation/ip_info_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/test_data.dart';

class MockIpInfoBloc extends MockBloc<IpInfoEvent, IpInfoState>
    implements IpInfoBloc {}

void main() {
  late MockIpInfoBloc bloc;

  setUpAll(() {
    registerFallbackValue(IpInfoRequested());
  });

  setUp(() {
    bloc = MockIpInfoBloc();
  });

  Widget wrap() => MaterialApp(
    home: BlocProvider<IpInfoBloc>.value(value: bloc, child: IpInfoView()),
  );

  testWidgets('show spinner in the loading state', (tester) async {
    when(() => bloc.state).thenReturn(IpInfoLoading());

    await tester.pumpWidget(wrap());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Retry'), findsNothing);
  });

  testWidgets('renders every field in the loaded state', (tester) async {
    when(() => bloc.state).thenReturn(IpInfoLoaded(tipInfo));

    await tester.pumpWidget(wrap());

    expect(find.text('223.238.172.132'), findsOneWidget);
    expect(find.text('Pune'), findsOneWidget);
    expect(find.text('Maharashtra'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('shows the error message and a retry button', (tester) async {
    when(() => bloc.state).thenReturn(IpInfoError('No internet connection'));

    await tester.pumpWidget(wrap());

    expect(find.text('No internet connection'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('tapping retry dispatches IpInfoRequested', (tester) async {
    when(() => bloc.state).thenReturn(IpInfoError('No internet connection'));

    await tester.pumpWidget(wrap());
    await tester.tap(find.text('Retry'));
    await tester.pump();

    verify(() => bloc.add(any(that: isA<IpInfoRequested>()))).called(1);
  });

  testWidgets('tapping the app-bar refresh dispatches IpInfoRequested', (
    tester,
  ) async {
    when(() => bloc.state).thenReturn(IpInfoLoaded(tipInfo));

    await tester.pumpWidget(wrap());
    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pump();

    verify(() => bloc.add(any(that: isA<IpInfoRequested>()))).called(1);
  });

  testWidgets('transitions from loading to loaded', (tester) async {
    final controller = StreamController<IpInfoState>();
    addTearDown(controller.close);
    whenListen(bloc, controller.stream, initialState: IpInfoInitial());

    await tester.pumpWidget(wrap());

    controller.add(IpInfoLoading());
    await tester.pump(); // loading frame
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    controller.add(IpInfoLoaded(tipInfo));
    await tester.pump(); // loaded frame
    expect(find.text('Pune'), findsOneWidget);
  });

  testWidgets('loaded state matches golden', (tester) async {
    when(() => bloc.state).thenReturn(IpInfoLoaded(tipInfo));
    await tester.pumpWidget(wrap());

    await expectLater(
      find.byType(IpInfoView),
      matchesGoldenFile('goldens/ip_info_loaded.png'),
    );
  });
}
