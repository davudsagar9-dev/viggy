import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:viggy/feature/auth/presentation/login_page.dart';
import 'package:viggy/feature/home/presentation/screens/main_screen.dart';
import 'package:viggy/utils/app_text_style.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _textScale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _textScale = Tween<double>(
      begin: 0.8,
      end: 1.2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.repeat(reverse: true);

    Future.delayed(const Duration(seconds: 3), () {
      _navigateNext();
    });
  }

  void _navigateNext() {
    final authBox = Hive.box('auth');
    final isLoggedIn = authBox.containsKey('currentUser');

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => isLoggedIn ? MainScreen() : const LoginPage(),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ScaleTransition(
              scale: _textScale,
              child: Text(
                'Viggy',
                style: ts56CFFFW900, // your style with shadows
              ),
            ),
            const SizedBox(height: 12),
            Text('Discover • Order • Enjoy', style: ts20CWhite70W400),
          ],
        ),
      ),
    );
  }
}
