// lib/auth/providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Bump whenever access/refresh tokens change (login, refresh, logout).
final tokenVersionProvider = StateProvider<int>((_) => 0);
