import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:viggy/feature/auth/presentation/login_page.dart';
import 'package:viggy/feature/home/presentation/widgets/glass_button.dart';
import 'package:viggy/feature/home/presentation/widgets/profile_info_tile.dart';
import 'package:viggy/feature/popup/general_popup.dart';
import 'package:viggy/feature/home/presentation/provider/home_page_provider.dart';
import 'package:viggy/utils/app_colors.dart';
import 'package:viggy/utils/app_text_style.dart';

import '../../../../core/services/hive_service.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: color000,
      body: ValueListenableBuilder(
        valueListenable: Hive.box('auth').listenable(),
        builder: (context, Box authBox, _) {
          final currentUserMobile = authBox.get('currentUser');

          if (currentUserMobile == null) {
            return const Center(child: Text('No user'));
          }

          return ValueListenableBuilder(
            valueListenable: Hive.box('users').listenable(),
            builder: (context, Box usersBox, _) {
              final userData = usersBox.get(currentUserMobile);

              if (userData == null) {
                return const Center(child: Text('User not found'));
              }

              return ProfileBody(
                imageBytes: userData['imageBytes'],
                name: userData['name'] ?? 'No Name',
                mobile: userData['mobile'] ?? '',
              );
            },
          );
        },
      ),
    );
  }
}

class ProfileBody extends ConsumerWidget {
  const ProfileBody({
    super.key,
    required this.imageBytes,
    required this.name,
    required this.mobile,
  });

  final Uint8List? imageBytes;
  final String name;
  final String mobile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          SizedBox(height: 50.h),
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              GlassButton(
                onTap: () {
                  ref.read(bottomNavIndexProvider.notifier).state = 0;
                },
                icon: Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              Text("Profile", style: ts20CFFFW700),
              GlassButton(
                onTap: () {},
                icon: Icon(Icons.more_vert, color: Colors.white, size: 20),
              ),
            ],
          ),
          SizedBox(height: 50.h),
          CircleAvatar(
            radius: 100.r,
            backgroundColor: Colors.amber,
            backgroundImage: imageBytes != null
                ? MemoryImage(imageBytes!)
                : null,
            child: imageBytes == null
                ? Icon(Icons.person, size: 100.r, color: colorFFF)
                : null,
          ),
          SizedBox(height: 20.h),
          ProfileInfoTile(icon: Icons.person, text: name),
          SizedBox(height: 20.h),
          ProfileInfoTile(icon: Icons.phone, text: mobile),
          SizedBox(height: 20.h),
          GestureDetector(
            onTap: () {
              showDeleteAccountConfirmationPopup(
                context: context,
                onConfirm: () async {
                  await HiveService.deleteUser(mobile);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                  );
                },
              );
            },
            child: ProfileInfoTile(icon: Icons.delete, text: "Delete Account"),
          ),
          SizedBox(height: 20.h),
          GestureDetector(
            onTap: () {
              showLogoutConfirmationPopup(
                context: context,

                onConfirm: () {
                  HiveService.logout();
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                  );
                },
              );
            },
            child: ProfileInfoTile(icon: Icons.logout, text: "Logout"),
          ),
        ],
      ),
    );
  }
}

/// LOGOUT CONFIRMATION POPUP
void showLogoutConfirmationPopup({
  required BuildContext context,
  required VoidCallback onConfirm,
}) {
  showGeneralPopup(
    context: context,
    // lottieAssetUrl: AppConstants.logoutLottie,
    popupText: "Are you sure want to logout?",
    blueButtonText: "Yes",
    whiteButtonText: "No",
    onPressedBlueButton: onConfirm,
    onPressedWhiteButton: () {
      Navigator.pop(context);
    },
    lottieAssetUrl: 'assets/lottie/logout_lottie.json',
  );
}

/// DELETE CONFIRMATION POPUP
void showDeleteAccountConfirmationPopup({
  required BuildContext context,
  required Future<void> Function() onConfirm,
}) {
  showGeneralPopup(
    context: context,
    lottieAssetUrl: 'assets/lottie/delete_lottie.json',
    popupText: "Are you sure you want to delete account?",
    blueButtonText: "Yes",
    whiteButtonText: "No",

    onPressedBlueButton: () async {
      await onConfirm();
    },
    onPressedWhiteButton: () {
      Navigator.pop(context);
    },
  );
}
