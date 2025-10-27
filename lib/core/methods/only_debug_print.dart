import 'package:flutter/foundation.dart';

void onlyDebugPrint(Object? object) {
  if (kDebugMode) print(object);
}
