import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../app_route/app_route.dart';

class WrapperScreen extends StatefulWidget {
  const WrapperScreen({super.key});

  @override
  State<WrapperScreen> createState() => _WrapperScreenState();
}

class _WrapperScreenState extends State<WrapperScreen> {
  @override
  void initState() {
    super.initState();
    _checkUser();
  }

  Future<void> _checkUser() async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      Get.offAllNamed(AppRoute.Login_screen);
      return;
    }

    await user.reload();
    user = FirebaseAuth.instance.currentUser;

    if (user != null && user.emailVerified) {
      Get.offAllNamed(AppRoute.Home_screen);
    } else {
      await FirebaseAuth.instance.signOut();
      Get.offAllNamed(AppRoute.Login_screen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
