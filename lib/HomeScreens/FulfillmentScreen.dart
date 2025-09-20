import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tally_app_lavalab/customWidgets/TransactionCard.dart';

class FulfillmentScreen extends StatefulWidget {
  const FulfillmentScreen({super.key});

  @override
  State<FulfillmentScreen> createState() => _FulfillmentScreenState();
}

class _FulfillmentScreenState extends State<FulfillmentScreen> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: Column(
        children: [
          Text("Your Orders", style: GoogleFonts.inter(fontSize: 22.5, letterSpacing: 2.0)),
          SizedBox(height: 25),
          Expanded(
            child: ListView(
  children: const [
    TransactionCard(
      productName: "Custom Hoodie",
      date: "Sep 12, 2025",
      price: 59.99,
      status: "Completed",
      imagePath: "assets/images/StussyShirt.png",
    ),
    TransactionCard(
      productName: "Vintage Baseball Cap",
      date: "Sep 5, 2025",
      price: 89.50,
      status: "Pending",
      imagePath: "assets/images/cap.png",
    ),
    TransactionCard(
      productName: "Graphic Tee",
      date: "Aug 28, 2025",
      price: 29.99,
      status: "Refunded",
      imagePath: "assets/images/Gildan H000 Hammer T-Shirt 1.png",
    ),
  ],
)

          )
        ],
      ),
    );
  }
}