import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../app_route/app_route.dart';

class home_screen extends StatefulWidget {
  const home_screen({super.key});

  @override
  State<home_screen> createState() => _home_screenState();
}

class _home_screenState extends State<home_screen> {
  bool _isloading = false;
  Future<void> _refreshData() async {
    await FirebaseAuth.instance.currentUser?.reload();
  }

  final GoogleSignIn googleSignIn = GoogleSignIn();
  Future<void> sign_Out() async {
    setState(() => _isloading = true);

    try {
      final user = FirebaseAuth.instance.currentUser;

      // Check provider type
      final isGoogleUser =
          user?.providerData.any((info) => info.providerId == 'google.com') ??
          false;

      if (isGoogleUser) {
        await googleSignIn.signOut(); // better than disconnect
      }

      await FirebaseAuth.instance.signOut();

      if (!mounted) return;
      Get.offAllNamed(AppRoute.Login_screen);
    } catch (e) {
      debugPrint(e.toString());

      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Logout Error")));
    } finally {
      if (mounted) {
        setState(() => _isloading = false);
      }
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

      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          final user = snapshot.data;
          return RefreshIndicator(
            onRefresh: _refreshData,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 100),
                  const Center(child: Text("Home Screen")),

                  Center(child: Text("Email: ${user?.email ?? "No Email"}")),

                  Center(child: Text("UID: ${user?.uid ?? "No UID"}")),

                  Center(
                    child: Text("Name: ${user?.displayName ?? "No Name"}"),
                  ),

                  // GUEST LOGIN BUTTON (ONLY WHEN USER = NULL)
                  user == null
                      ? Padding(
                          padding: const EdgeInsets.all(18.0),
                          child: ElevatedButton(
                            onPressed: () {
                              Get.toNamed(AppRoute.Login_screen);
                            },
                            child: const Text("Guest, Please Login"),
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.all(18.0),
                          child: InkWell(
                            onTap: _isloading ? null : sign_Out,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.black),
                              ),
                              child: Center(
                                child: _isloading
                                    ? const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.black,
                                        ),
                                      )
                                    : const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.logout),
                                          SizedBox(width: 10),
                                          Text("Log Out"),
                                        ],
                                      ),
                              ),
                            ),
                          ),
                        ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
