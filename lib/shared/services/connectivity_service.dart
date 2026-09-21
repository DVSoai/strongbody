import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

@lazySingleton
class ConnectivityService {
  final InternetConnection _internetConnection = InternetConnection();

  Future<bool> get isConnected => _internetConnection.hasInternetAccess;

  Stream<bool> get onStatusChange => _internetConnection.onStatusChange.map(
    (status) => status == InternetStatus.connected,
  );
}
