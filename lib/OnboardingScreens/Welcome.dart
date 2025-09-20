import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tally_app_lavalab/OnboardingScreens/LoginPage.dart';
import 'package:tally_app_lavalab/customWidgets/RoundedColorButton.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  @override
  Widget build(BuildContext context) {
    Size screenDimensions = MediaQuery.of(context).size;

    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/Tally_Logo_Transparent.png",
                    width: screenDimensions.width * 0.5,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "Tally",
                    style: GoogleFonts.inter(
                      color: Color.fromRGBO(68, 78, 170, 1),
                      fontSize: 43,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 3.0,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Where Ideas Become Outfits",
                    style: GoogleFonts.inter(color: Colors.grey, fontSize: 22),
                  ),
                ],
              ),
            ),
        
            Padding(
              padding: const EdgeInsets.only(bottom: 80), 
              child: ColorButton(
                text: "Let's Get Started",
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context)=> LogInScreen())
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
