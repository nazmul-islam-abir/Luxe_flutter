import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:luxe/app_route/app_route.dart';

class verification_link extends StatefulWidget {
  const verification_link({super.key});

  @override
  State<verification_link> createState() => _verification_linkState();
}

class _verification_linkState extends State<verification_link> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.width * 0.7,
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.email_outlined,
                size: MediaQuery.of(context).size.width * 0.5,
                color: Colors.white,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Text(
              "Verify your email",
              style: GoogleFonts.lora(
                fontSize: MediaQuery.of(context).size.width * 0.07,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 18.0, left: 18),
            child: Text(
              textAlign: TextAlign.center,
              "We've sent a verification link to your email address. Please click the link to activate your account.",
              style: GoogleFonts.robotoMono(fontSize: 16),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Material(
              color: Colors.black,
              child: InkWell(
                splashColor: Colors.white24,
                highlightColor: Colors.white10,
                onTap: () => Get.toNamed(AppRoute.Login_screen),

                child: Padding(
                  padding: const EdgeInsets.all(26.0),
                  child: Center(
                    child: Text(
                      "Back To LOG IN",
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
    );
  }
}
