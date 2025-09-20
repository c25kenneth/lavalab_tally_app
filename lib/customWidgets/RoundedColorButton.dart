import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ColorButton extends StatelessWidget {
  final String text;
  Function()? onPressed;
  final Color color;

  ColorButton({
    required this.text,
    this.onPressed,
    this.color = const Color.fromRGBO(68, 78, 170,1),
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const double borderRadius = 15;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 35),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(
          text,
          style: GoogleFonts.inter(color: Colors.white, fontSize: 16),
        ),
        SizedBox(width: 25,),
        Icon(Icons.arrow_forward, color: Colors.white, size: 18,)
      ]),
      ),
    );
  }
}
