
import 'package:flutter/cupertino.dart';

// typedef WidgetBuilder<T> = Widget Function(BuildContext context, T value);

extension ValueNotifierBuild<T> on ValueNotifier<T> {
  /// --------------
  /// bool.cBuild()
  /// double.cBuild()
  /// String.cBuild()
  /// int.cBuild()
  /// [].cBuild()
  /// Map.cBuild()
  /// T.cBuild()
  Widget CBuild({
    required ValueWidgetBuilder<T> builder,
  }){
    return ValueListenableBuilder(valueListenable: this, builder: builder);
 }
}


/// 扩展 ValueNotifier<List>
extension ListNotifierExt<T> on ValueNotifier<List<T>> {
  void addItem(T item) {
    value.add(item);
    notifyListeners();
  }

  void addAllItems(Iterable<T> items) {
    value.addAll(items);
    notifyListeners();
  }

  void removeItem(T item) {
    value.remove(item);
    notifyListeners();
  }

  void clearItems() {
    value.clear();
    notifyListeners();
  }
}

/// 扩展 ValueNotifier<Map>
extension MapNotifierExt<K, V> on ValueNotifier<Map<K, V>> {
  void put(K key, V val) {
    value[key] = val;
    notifyListeners();
  }

  void removeKey(K key) {
    value.remove(key);
    notifyListeners();
  }

  void clearMap() {
    value.clear();
    notifyListeners();
  }
}


