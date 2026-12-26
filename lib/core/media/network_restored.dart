import 'package:flutter/foundation.dart';

class NetworkRestored extends ChangeNotifier {
  NetworkRestored._();

  static final NetworkRestored instance = NetworkRestored._();

  void announce() => notifyListeners();
}
