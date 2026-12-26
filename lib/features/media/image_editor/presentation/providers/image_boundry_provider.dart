import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final editBoundaryKeyProvider =
    Provider.autoDispose<GlobalKey>(
  (ref) => GlobalKey(),
);
