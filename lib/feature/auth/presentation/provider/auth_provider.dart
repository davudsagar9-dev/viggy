import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final phoneNumaberProvider = StateProvider.autoDispose<TextEditingController>((
  ref,
) {
  final controller = TextEditingController();
  ref.onDispose(controller.dispose);
  return controller;
});

final mobileProvider = Provider<TextEditingController>((ref) {
  return TextEditingController();
});

final passwordProvider = Provider<TextEditingController>((ref) {
  return TextEditingController();
});

final registerMobileProvider = Provider<TextEditingController>((ref) {
  return TextEditingController();
});

final registerPasswordProvider = Provider<TextEditingController>((ref) {
  return TextEditingController();
});

final registerNameProvider = Provider<TextEditingController>((ref) {
  return TextEditingController();
});

final registerConfirmPasswordProvider = Provider<TextEditingController>((ref) {
  return TextEditingController();
});

final isObscureProvider = StateProvider<bool>((ref) => true);
final confirmPasswordObscureProvider = StateProvider<bool>((ref) => true);

final profileImageProvider = StateProvider<File?>((ref) => null);
final loadingProvider = StateProvider<bool>((ref) => false);
