import 'package:flutter/foundation.dart';

class MessageListLiveValue<T> extends ChangeNotifier
    implements ValueListenable<T> {
  MessageListLiveValue(this._value);

  T _value;

  @override
  T get value => _value;

  void update(T next, {required bool notify}) {
    if (_value == next) {
      return;
    }
    _value = next;
    if (notify) {
      notifyListeners();
    }
  }
}
