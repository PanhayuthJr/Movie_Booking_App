import 'package:flutter_riverpod/flutter_riverpod.dart';

final authStateProvider = StateProvider<bool>((ref) => false);

final userProfileProvider = StateProvider<Map<String, String>?>((ref) => null);
