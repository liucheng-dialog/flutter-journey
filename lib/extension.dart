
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





// import 'package:flutter/cupertino.dart';
//
// // 改进的通用构建方法
// extension ValueNotifierBuild<T> on ValueNotifier<T> {
//   /// 简化ValueListenableBuilder的使用
//   Widget cBuild({
//     required ValueWidgetBuilder<T> builder,
//     Widget? child,
//   }) {
//     return ValueListenableBuilder(
//       valueListenable: this,
//       builder: builder,
//       child: child,
//     );
//   }
//
//   /// 更新值并通知监听者
//   void updateValue(T newValue) {
//     if (value != newValue) {
//       value = newValue;
//       // 对于不可变对象，这里会自动触发notifyListeners
//     }
//   }
// }
//
// /// 扩展 ValueNotifier<List>
// extension ListNotifierExt<T> on ValueNotifier<List<T>> {
//   // 基础操作保持不变，但增加空安全检查
//   void addItem(T item) {
//     if (value == null) return;
//     value.add(item);
//     notifyListeners();
//   }
//
//   void addAllItems(Iterable<T> items) {
//     if (value == null) return;
//     value.addAll(items);
//     notifyListeners();
//   }
//
//   void removeItem(T item) {
//     if (value == null) return;
//     if (value.remove(item)) {
//       notifyListeners();
//     }
//   }
//
//   void clearItems() {
//     if (value == null || value.isEmpty) return;
//     value.clear();
//     notifyListeners();
//   }
//
//   // 新增范围操作
//   void removeRange(int start, int end) {
//     if (value == null || start >= end || start < 0 || end > value.length) return;
//     value.removeRange(start, end);
//     notifyListeners();
//   }
//
//   void insertItem(int index, T item) {
//     if (value == null || index < 0 || index > value.length) return;
//     value.insert(index, item);
//     notifyListeners();
//   }
//
//   // 不可变操作 - 返回新列表而不修改原始数据
//   void replaceWithNewList(List<T> newList) {
//     value = List.from(newList);
//     // 对于不可变赋值，会自动触发notifyListeners
//   }
//
//   // 过滤操作
//   void filter(bool Function(T) test) {
//     if (value == null) return;
//     final newList = value.where(test).toList();
//     if (!_listsAreEqual(value, newList)) {
//       value = newList;
//     }
//   }
//
//   // 辅助方法：检查列表是否相等
//   bool _listsAreEqual(List<T> a, List<T> b) {
//     if (a.length != b.length) return false;
//     for (int i = 0; i < a.length; i++) {
//       if (a[i] != b[i]) return false;
//     }
//     return true;
//   }
// }
//
// /// 扩展 ValueNotifier<Map>
// extension MapNotifierExt<K, V> on ValueNotifier<Map<K, V>> {
//   // 基础操作保持不变
//   void put(K key, V val) {
//     if (value == null) return;
//     value[key] = val;
//     notifyListeners();
//   }
//
//   void removeKey(K key) {
//     if (value == null || !value.containsKey(key)) return;
//     value.remove(key);
//     notifyListeners();
//   }
//
//   void clearMap() {
//     if (value == null || value.isEmpty) return;
//     value.clear();
//     notifyListeners();
//   }
//
//   // 批量操作
//   void putAll(Map<K, V> entries) {
//     if (value == null || entries.isEmpty) return;
//     value.addAll(entries);
//     notifyListeners();
//   }
//
//   // 不可变操作
//   void replaceWithNewMap(Map<K, V> newMap) {
//     value = Map.from(newMap);
//   }
//
//   // 检查是否包含键
//   bool contains(K key) {
//     return value?.containsKey(key) ?? false;
//   }
//
//   // 获取值，带默认值
//   V? getValue(K key, {V? defaultValue}) {
//     return value?[key] ?? defaultValue;
//   }
// }
