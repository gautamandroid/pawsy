import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

bool get initialIsAuthenticated =>
    Supabase.instance.client.auth.currentSession != null;

final currentUserEmailProvider = Provider<String?>((ref) {
  return ref
      .watch(currentUserProvider)
      .when(
        data: (user) => user?.email,
        loading: () => Supabase.instance.client.auth.currentUser?.email,
        error: (_, _) => null,
      );
});

/// Provider that tracks the current authentication state as a stream
/// Returns true if user is authenticated, false otherwise
final authStateProvider = StreamProvider<bool>((ref) {
  final client = Supabase.instance.client;

  return client.auth.onAuthStateChange
      .map((event) => event.session != null)
      .distinct();
});

/// Convenience provider that provides a simple bool value
/// Use this when you just need to check if user is authenticated
final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref
      .watch(authStateProvider)
      .when(
        data: (isAuth) => isAuth,
        loading: () => initialIsAuthenticated,
        error: (_, _) => false,
      );
});

/// Provider that exposes a stream for GoRouter's refreshListenable
/// Emits whenever auth state changes to trigger router refresh
final authStreamProvider = Provider<Stream<dynamic>>((ref) {
  final client = Supabase.instance.client;

  // Map auth changes to a simple stream that GoRouter can listen to
  return client.auth.onAuthStateChange.map((_) => null);
});

/// Provider that provides the current authenticated user
/// Returns null if no user is authenticated
final currentUserProvider = StreamProvider<User?>((ref) {
  final client = Supabase.instance.client;

  return client.auth.onAuthStateChange
      .map((event) => event.session?.user)
      .distinct();
});
