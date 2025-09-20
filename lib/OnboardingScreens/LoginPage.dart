import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tally_app_lavalab/HomeScreens/HomePage.dart';
import 'package:tally_app_lavalab/backend/FirebaseFunctions.dart';
import 'package:tally_app_lavalab/constants/AppColorScheme.dart';
import 'package:tally_app_lavalab/customWidgets/SignInWithApple.dart';
import 'package:tally_app_lavalab/customWidgets/SignInWithFaceBook.dart';
import 'package:tally_app_lavalab/customWidgets/SignInWithGoogleButton.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => LogInScreenState();
}

class LogInScreenState extends State<LogInScreen> {
  GoogleAuthService _googleAuthService = GoogleAuthService(); 

  String errorText = "";
  @override
  Widget build(BuildContext context) {
    Size screenDimensions = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color.fromRGBO(68, 78, 170, 1),
      body: Stack(
        children: [
          Positioned(
            top: 80,
            left: 20,
            child: Text(
              "Continue to Tally",
              style: GoogleFonts.inter(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.85,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, -3),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  children: [
                    const SizedBox(height: 40), 
                    Align(
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        "assets/images/undraw_window-shopping_9l2k.svg",
                        width: screenDimensions.width * 0.7,
                      ),
                    ),
                    const Spacer(),
                    GoogleBtn1(onPressed: () async {
                      dynamic signInResult = await _googleAuthService.signInWithGoogleFirebase();

                      if (signInResult.runtimeType == String) {
                        setState(() {
                          errorText = signInResult; 
                        });
                      } else {

                        Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => HomePage()), (Route<dynamic> r) => false);

                    }}),
                    const SizedBox(height: 10),
                    AppleBtn1(onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => HomePage()), (Route<dynamic> r) => false);
                    }),
                    const SizedBox(height: 10),
                    FacebookBtn1(onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => HomePage()), (Route<dynamic> r) => false);
                    }),
                    const Spacer(),
                    Center(
                      child: RichText(
  textAlign: TextAlign.center,
  text: TextSpan(
    style: GoogleFonts.inter(
      fontSize: 13,
      color: Colors.grey,
    ),
    children: [
      const TextSpan(text: "By continuing, you agree to our "),
      TextSpan(
        text: "Terms",
        style: TextStyle(
          color: primaryColor, 
          fontWeight: FontWeight.w600,
        ),
      ),
      const TextSpan(text: " & "),
      TextSpan(
        text: "Privacy Policy",
        style: TextStyle(
          color: primaryColor, 
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  ),
),

                    ),
                    const SizedBox(height: 45),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
