import 'package:dio/dio.dart';
import 'package:flutter_demo_book/core/dio_cliient.dart';
import 'package:flutter_demo_book/features/ip_info/data/ip_info_repository.dart';
import 'package:flutter_demo_book/features/ip_info/presentation/ip_info_bloc.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

void initDependencies() {
  sl.registerLazySingleton<Dio>(() => buildDio());

  sl.registerLazySingleton<IpInfoRepository>(() => IpInfoRepositoryImpl(sl()));

  sl.registerFactory(() => IpInfoBloc(sl()));
}
