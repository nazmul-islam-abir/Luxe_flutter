import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../app_route/app_route.dart';

class terms_condition extends StatefulWidget {
  const terms_condition({super.key});

  @override
  State<terms_condition> createState() => _terms_conditionState();
}

class _terms_conditionState extends State<terms_condition> {
  bool _isCheck = false;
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
          children: [
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Text(
                "Terms & Conditions",
                style: GoogleFonts.lora(
                  fontSize: MediaQuery.of(context).size.width * 0.07,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 18.0,
                right: 18,
                bottom: 58,
                top: 5,
              ),
              child: Divider(),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Text(
                "01. Introduction",
                style: GoogleFonts.lobsterTwo(
                  fontStyle: FontStyle.italic,
                  fontSize: MediaQuery.of(context).size.width * 0.09,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 18.0, left: 18),
              child: Text(
                textAlign: TextAlign.justify,
                "Welcome to LUXE. By accessing our boutique digital space or purchasing our curated items, you agree to be bound by the following terms. We believe in transparency and mutual respect; these conditions are designed to protect both the integrity of our platform and your experience as a valued client.",
                style: GoogleFonts.firaSans(fontSize: 18),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 18.0,
                right: 18,
                top: 15,
                bottom: 50,
              ),
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.width * 0.7,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: AssetImage("assets/register.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Text(
                "02. Use of Service",
                style: GoogleFonts.lobsterTwo(
                  fontStyle: FontStyle.italic,
                  fontSize: MediaQuery.of(context).size.width * 0.09,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 18.0, left: 18, bottom: 18),
              child: Text(
                textAlign: TextAlign.justify,
                "Welcome to LUXE. By accessing our boutique digital space or purchasing our curated items, you agree to be bound by the following terms. We believe in transparency and mutual respect; these conditions are designed to protect both the integrity of our platform and your experience as a valued client.",
                style: GoogleFonts.firaSans(fontSize: 18),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 18,
                      right: 18,
                      bottom: 10,
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 18,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Accounts must be created with authentic personal data.",
                      textAlign: TextAlign.justify,
                      style: GoogleFonts.firaSans(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 18, right: 18, bottom: 58),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: const Icon(
                      Icons.check,
                      size: 18,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Users are responsible for maintaining the confidentiality of their credentials.",
                      textAlign: TextAlign.justify,
                      style: GoogleFonts.firaSans(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),

            Container(
              width: MediaQuery.of(context).size.width,
              color: Colors.deepPurple,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Text(
                      "03. Intellectual Property",
                      style: GoogleFonts.lobsterTwo(
                        color: Colors.white,
                        fontStyle: FontStyle.italic,
                        fontSize: MediaQuery.of(context).size.width * 0.09,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      right: 18.0,
                      left: 18,
                      bottom: 18,
                    ),
                    child: Text(
                      textAlign: TextAlign.justify,
                      "All content, including photography, typography, layouts, and brand assets, are the exclusive property of LUXE. Unauthorized reproduction or distribution is strictly prohibited. Our aesthetic is our heritage.",
                      style: GoogleFonts.firaSans(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 58),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Text(
                "04. Privacy Policy",
                style: GoogleFonts.lobsterTwo(
                  fontStyle: FontStyle.italic,
                  fontSize: MediaQuery.of(context).size.width * 0.09,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 18.0, left: 18, bottom: 58),
              child: Text(
                textAlign: TextAlign.justify,
                "Your privacy is the cornerstone of our trust. We collect only what is necessary to deliver your curated experience. For a detailed view of how we manage your digital footprint",
                style: GoogleFonts.firaSans(fontSize: 18),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Text(
                "05. Limitation of Liability",
                style: GoogleFonts.lobsterTwo(
                  fontStyle: FontStyle.italic,
                  fontSize: MediaQuery.of(context).size.width * 0.09,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                right: 18.0,
                left: 18,
                bottom: 118,
              ),
              child: Text(
                textAlign: TextAlign.justify,
                "LUXE provides its services as is without warranty of any kind. We are not liable for any indirect, incidental, or consequential damages arising from your use of the platform. Our commitment is to excellence, but we recognize the limitations of digital infrastructures.",
                style: GoogleFonts.firaSans(fontSize: 18),
              ),
            ),

            Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Text(
                      "LUXE",
                      style: GoogleFonts.playfair(
                        color: Colors.white,
                        fontSize: MediaQuery.of(context).size.width * 0.09,
                        fontWeight: FontWeight(700),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: () {
                          if (_isCheck) {
                            Get.toNamed(
                              AppRoute.REGISTRATION_SCREEN,
                              arguments: _isCheck,
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Please accept the terms"),
                              ),
                            );
                          }
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Checkbox(
                              value: _isCheck,
                              onChanged: (value) {
                                setState(() {
                                  _isCheck = value!;
                                });
                              },
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                "Accept The Terms & Conditions",
                                style: GoogleFonts.robotoMono(
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
