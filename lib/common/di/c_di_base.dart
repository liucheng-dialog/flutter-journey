
import 'dart:async';

/// V1 已废弃
abstract class DependencyInjectionBase {
  int scope = -1;
  int sort = DateTime.now().millisecond;
  FutureOr setup();
}
