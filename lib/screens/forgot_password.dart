import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../app_route/app_route.dart';

class forgot_pass_screen extends StatefulWidget {
  const forgot_pass_screen({super.key});

  @override
  State<forgot_pass_screen> createState() => _forgot_pass_screenState();
}

class _forgot_pass_screenState extends State<forgot_pass_screen> {
  TextEditingController emailController = TextEditingController();

  bool _isLoading = false;

  Future<void> reset_pass() async {
    if (emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter your email address"),
          backgroundColor: Colors.black,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailController.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Reset link sent! Check your email."),
          backgroundColor: Colors.green,
        ),
      );
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        Get.offNamed(AppRoute.Login_screen);
      }
    } on FirebaseAuthException catch (e) {
      String message = "Something went wrong";

      if (e.code == 'user-not-found') {
        message = "This email is not registered";
      }

      if (e.code == 'invalid-email') {
        message = "Invalid email format";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "LUXE",
              style: GoogleFonts.playfair(
                fontSize: MediaQuery.of(context).size.width * 0.09,
                fontWeight: FontWeight(700),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.width * 0.72,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: AssetImage("assets/forgotpass.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                "Forgot Password",
                style: GoogleFonts.lora(
                  fontSize: MediaQuery.of(context).size.width * 0.07,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 18.0,
                right: 18,
                top: 18,
                bottom: 35,
              ),
              child: Text(
                textAlign: TextAlign.center,
                "Enter the email address associated with your account and we'll send you a link to reset your password.",
                style: GoogleFonts.robotoMono(fontSize: 14),
              ),
            ),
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
              padding: const EdgeInsets.only(right: 18, left: 18, bottom: 18),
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
              padding: const EdgeInsets.all(18.0),
              child: Material(
                color: Colors.black,
                child: InkWell(
                  splashColor: Colors.white24,
                  highlightColor: Colors.white10,
                  onTap: () => reset_pass(),

                  child: const Padding(
                    padding: EdgeInsets.all(26.0),
                    child: Center(
                      child: Text(
                        "SEND RESET LINK",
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
          ],
        ),
      ),
    );
  }
}
