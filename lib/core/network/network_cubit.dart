import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/services/connectivity_service.dart';

enum NetworkStatus { initial, connected, disconnected }

class NetworkCubit extends Cubit<NetworkStatus> {
  final ConnectivityService _connectivityService;
  StreamSubscription<bool>? _subscription;

  NetworkCubit(this._connectivityService) : super(NetworkStatus.initial) {
    _monitor();
  }

  void _monitor() {
    _subscription = _connectivityService.onStatusChange.listen((isConnected) {
      emit(isConnected ? NetworkStatus.connected : NetworkStatus.disconnected);
    });
    _connectivityService.isConnected.then(
      (isConnected) => emit(
        isConnected ? NetworkStatus.connected : NetworkStatus.disconnected,
      ),
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
