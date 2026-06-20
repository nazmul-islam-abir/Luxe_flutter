import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

import '../app_route/app_route.dart';

class login_screen extends StatefulWidget {
  const login_screen({super.key});
  @override
  State<login_screen> createState() => _login_screenState();
}

class _login_screenState extends State<login_screen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool _isloading = false;
  bool _google_isloading = false;

  Future<void> SingIn() async {
    setState(() {
      _isloading = true;
    });
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          );
      if (userCredential.user != null && !userCredential.user!.emailVerified) {
        // Force sign out immediately so Firebase auth state drops back to null
        await FirebaseAuth.instance.signOut();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please verify your email before logging in."),
          ),
        );
        return; // Stop execution here
      } else {
        emailController.clear();
        passwordController.clear();
        Get.offAllNamed(AppRoute.Home_screen);
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login Successful")));
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.message ?? "Log In Failed")));
    } finally {
      setState(() {
        _isloading = false;
      });
    }
  }

  final GoogleSignIn googleSignIn = GoogleSignIn();

  Future<void> _google_signin() async {
    setState(() => _google_isloading = true);

    try {
      await googleSignIn.signOut(); // IMPORTANT FIX

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        setState(() => _google_isloading = false);
        return;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );

      final isNewUser = userCredential.additionalUserInfo?.isNewUser ?? false;

      if (!mounted) return;

      if (isNewUser) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Created new account")));
        Get.offAllNamed(AppRoute.REGISTRATION_SCREEN);
        return;
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Welcome back")));
        Get.offAllNamed(AppRoute.Home_screen);
      }
    } catch (e) {
      debugPrint(e.toString());
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Google Sign-In Failed")));
    } finally {
      if (mounted) {
        setState(() => _google_isloading = false);
      }
    }
  }

  Future<void> guestLogin() async {
    try {
      await FirebaseAuth.instance.signInAnonymously();
      Get.toNamed(AppRoute.Home_screen);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login As A Guest")));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Guest Login Failed: ${e.toString()}")),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 120),
            Center(
              child: Text(
                "LUXE",
                style: GoogleFonts.playfair(
                  fontSize: MediaQuery.of(context).size.width * 0.09,
                  fontWeight: FontWeight(700),
                ),
              ),
            ),
            SizedBox(height: 15),
            Center(
              child: Text(
                "WELCOME BACK",
                style: GoogleFonts.lora(
                  fontSize: MediaQuery.of(context).size.width * 0.07,
                ),
              ),
            ),
            SizedBox(height: 15),
            Center(
              child: Text(
                "Please Enter Your Details To Login",
                style: GoogleFonts.robotoMono(fontSize: 16),
              ),
            ),
            SizedBox(height: 35),

            Padding(
              padding: const EdgeInsets.only(right: 18, left: 18, top: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Email Address",
                    style: TextStyle(color: Colors.black87, fontSize: 14),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 18, left: 18, bottom: 12),
              child: TextField(
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.emailAddress,
                controller: emailController,
                decoration: InputDecoration(
                  hintText: "example@gmail.com",
                  hintStyle: GoogleFonts.robotoMono(color: Colors.black45),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(right: 18, left: 18, top: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Password",
                    style: TextStyle(color: Colors.black87, fontSize: 14),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(right: 18, left: 18, bottom: 12),
              child: TextField(
                textInputAction: TextInputAction.done,
                keyboardType: TextInputType.visiblePassword,
                controller: passwordController,
                obscureText: _obscureText,
                decoration: InputDecoration(
                  hintText: "**************",
                  hintStyle: GoogleFonts.robotoMono(color: Colors.black45),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () => setState(() {
                      _obscureText = !_obscureText;
                    }),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 18.0, top: 5, bottom: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () => Get.toNamed(AppRoute.FORGOT_PASS_SCREEN),
                    child: Text(
                      "Forgot Password?",
                      style: TextStyle(
                        color: Colors.black45,
                        decoration: TextDecoration.underline,
                        decorationThickness: 2,
                        decorationColor: Colors.black45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Material(
                color: Colors.black,
                child: InkWell(
                  splashColor: Colors.white24,
                  highlightColor: Colors.white10,
                  onTap: _isloading ? null : SingIn,

                  child: Padding(
                    padding: const EdgeInsets.all(26.0),
                    child: Center(
                      child: _isloading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              "LOG IN",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Row(
                children: [
                  Expanded(child: Divider()),
                  SizedBox(width: 20),
                  Text("OR", style: TextStyle(color: Colors.grey)),
                  SizedBox(width: 20),
                  Expanded(child: Divider()),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                right: 18,
                left: 18,
                top: 9,
                bottom: 9,
              ),
              child: InkWell(
                onTap: _google_signin,
                splashColor: Colors.black12,
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(26.0),
                    child: Center(
                      child: _google_isloading
                          ? const CircularProgressIndicator(color: Colors.black)
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/googleicon.png',
                                  width: 20,
                                  height: 20,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Continue With Google",
                                  style: TextStyle(color: Colors.black),
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                right: 18,
                left: 18,
                top: 9,
                bottom: 9,
              ),
              child: InkWell(
                onTap: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Up Coming Soon..")));
                },
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(26.0),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.apple),
                          SizedBox(width: 10),
                          Text(
                            "Continue With Apple   ",
                            style: TextStyle(color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                right: 18,
                left: 18,
                top: 9,
                bottom: 9,
              ),
              child: InkWell(
                onTap: () => Get.toNamed(AppRoute.Home_screen),
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(26.0),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.person),
                          SizedBox(width: 10),
                          Text(
                            "Continue As A Guest   ",
                            style: TextStyle(color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 35),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("New To LUXE?"),
                SizedBox(width: 10),
                InkWell(
                  onTap: () {
                    Get.toNamed(AppRoute.REGISTRATION_SCREEN);
                  },
                  child: Text(
                    "Create An Account",
                    style: TextStyle(
                      decorationThickness: 2,
                      decoration: TextDecoration.underline,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 100),

            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Text(
                "© 2026 Shoplixa. All rights reserved. Create By Nazmul Islam Abir",
                style: TextStyle(color: Colors.black26),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
