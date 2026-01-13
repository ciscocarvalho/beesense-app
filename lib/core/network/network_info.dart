import 'package:connectivity_plus/connectivity_plus.dart';

/// Interface para verificar conectividade de rede
abstract class INetworkInfo {
  Future<bool> get isConnected;
}

/// Implementação de verificação de conectividade
class NetworkInfo implements INetworkInfo {
  NetworkInfo(this._connectivity);

  final Connectivity _connectivity;

  @override
  Future<bool> get isConnected async {
    final result = await _connectivity.checkConnectivity();
    return result.contains(ConnectivityResult.mobile) ||
        result.contains(ConnectivityResult.wifi) ||
        result.contains(ConnectivityResult.ethernet);
  }
}
