import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/flowbit_app.dart';

void main() {
  // ProviderScope is the root container for Riverpod.
  // Any Provider we create later can be read from widgets below this point.
  runApp(const ProviderScope(child: FlowbitApp()));
}
