import 'package:app_vcr/features/auth/presentation/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void logout(WidgetRef ref) {
  ref.read(authProvider.notifier).logout();
}
