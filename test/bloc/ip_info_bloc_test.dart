import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_demo_book/features/ip_info/data/ip_info_repository.dart';
import 'package:flutter_demo_book/features/ip_info/domain/response_data.dart';
import 'package:flutter_demo_book/features/ip_info/presentation/ip_info_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/test_data.dart';

void main() {
  late MockIpInfoRepository repository;

  setUp(() => repository = MockIpInfoRepository());

  test('initial state is IpInfoInitial', () {
    expect(IpInfoBloc(repository).state, isA<IpInfoInitial>());
  });

  blocTest<IpInfoBloc, IpInfoState>(
    'emits [Loading, Loaded] when the repository succeeds',
    build: () {
      when(() => repository.getIpInfo()).thenAnswer((_) async => tipInfo);
      return IpInfoBloc(repository);
    },
    act: (bloc) => bloc.add(IpInfoRequested()),
    expect: () => [
      isA<IpInfoLoading>(),
      isA<IpInfoLoaded>().having((s) => s.ipData.city, 'city', 'Pune'),
    ],
    verify: (_) {
      verify(() => repository.getIpInfo()).called(1);
    },
  );

  blocTest<IpInfoBloc, IpInfoState>(
    'emits [Loading, Error] with the failure message when it fails',
    build: () {
      when(
        () => repository.getIpInfo(),
      ).thenThrow(const Failure('No internet connection'));
      return IpInfoBloc(repository);
    },
    act: (bloc) => bloc.add(IpInfoRequested()),
    expect: () => [
      isA<IpInfoLoading>(),
      isA<IpInfoError>().having(
        (s) => s.message,
        'message',
        'No internet connection',
      ),
    ],
  );

  blocTest<IpInfoBloc, IpInfoState>(
    'refreshing after an error emits Loading then Loaded',
    build: () {
      when(() => repository.getIpInfo()).thenAnswer((_) async => tipInfo);
      return IpInfoBloc(repository);
    },
    seed: () => IpInfoError('No internet connection'),
    act: (bloc) => bloc.add(IpInfoRequested()),
    expect: () => [isA<IpInfoLoading>(), isA<IpInfoLoaded>()],
  );

  blocTest<IpInfoBloc, IpInfoState>(
    'does not emit after close',
    build: () {
      when(() => repository.getIpInfo()).thenAnswer((_) async {
        await Future<void>.delayed(const Duration(milliseconds: 50));
        return tipInfo;
      });
      return IpInfoBloc(repository);
    },
    act: (bloc) async {
      bloc.add(IpInfoRequested());
      await bloc.close();
    },
    expect: () => [isA<IpInfoLoading>()],
  );

  blocTest<IpInfoBloc, IpInfoState>(
    'droppable ignores a second request while one is in flight',
    build: () {
      when(() => repository.getIpInfo()).thenAnswer((_) async {
        await Future<void>.delayed(const Duration(milliseconds: 100));
        return tipInfo;
      });
      return IpInfoBloc(repository);
    },
    act: (bloc) {
      bloc.add(IpInfoRequested());
      bloc.add(IpInfoRequested()); // dropped
    },
    wait: const Duration(milliseconds: 200),
    expect: () => [isA<IpInfoLoading>(), isA<IpInfoLoaded>()],
    verify: (_) => verify(() => repository.getIpInfo()).called(1),
  );
}

class MockIpInfoRepository extends Mock implements IpInfoRepository {}
