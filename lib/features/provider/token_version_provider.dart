// lib/auth/providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Bump whenever access/refresh tokens change (login, refresh, logout).
final tokenVersionProvider = StateProvider<int>((_) => 0);

/// Holds the current like state per item
///  (nullable so we can fall back to initial).
final likeStateProvider =
    StateProvider.family<bool?, String>((ref, id) => null);

/// A simple tick to re-trigger the bounce even when toggling to the same icon.
final likeBounceTickProvider =
    StateProvider.family<int, String>((ref, id) => 0);
