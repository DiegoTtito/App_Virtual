import 'package:app_vcr/features/auth/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final goRouterNotifierProvider = Provider((ref) {
  final authNotifier = ref.read(authProvider.notifier);
  return GoRouterNotifier(
    authNotifier: authNotifier,
  );
});

class GoRouterNotifier extends ChangeNotifier {
  final AuthNotifier authNotifier;
  AuthStatus _authStatus = AuthStatus.checking;

  GoRouterNotifier({
    required this.authNotifier,
  }) {
    authNotifier.addListener((state) async {
      authStatus = state.authStatus;
      if (state.user != null) {}
    });
  }

  AuthStatus get authStatus => _authStatus;

  set authStatus(AuthStatus value) {
    _authStatus = value;
    notifyListeners();
  }
}
