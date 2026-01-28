import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:viggy/feature/auth/presentation/provider/auth_provider.dart';

Future<void> pickProfileImage({required WidgetRef ref}) async {
  final picker = ImagePicker();
  final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

  if (pickedFile != null) {
    ref.read(profileImageProvider.notifier).state = File(pickedFile.path);
  }
}
