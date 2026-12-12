import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_demo_book/features/ip_info/domain/response_data.dart';

import '../data/ip_info_repository.dart';

import 'package:bloc_concurrency/bloc_concurrency.dart';

sealed class IpInfoEvent {}

class IpInfoRequested extends IpInfoEvent {}

sealed class IpInfoState {}

class IpInfoInitial extends IpInfoState {}

class IpInfoLoading extends IpInfoState {}

class IpInfoLoaded extends IpInfoState {
  final ResponseData ipData;

  IpInfoLoaded(this.ipData);
}

class IpInfoError extends IpInfoState {
  final String message;

  IpInfoError(this.message);
}

class IpInfoBloc extends Bloc<IpInfoEvent, IpInfoState> {
  final IpInfoRepository repository;

  IpInfoBloc(this.repository) : super(IpInfoInitial()) {
    on<IpInfoRequested>(fetchData, transformer: droppable());
  }

  FutureOr<void> fetchData(event, emit) async {
    emit(IpInfoLoading());

    try {
      final info = await repository.getIpInfo();
      emit(IpInfoLoaded(info));
    } on Failure catch (e) {
      emit(IpInfoError(e.message));
    }
  }
}
