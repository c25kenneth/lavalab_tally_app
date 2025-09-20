import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tally_app_lavalab/customWidgets/ProductsCard.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: Column(
        children: [
          Text("Your Products", style: GoogleFonts.inter(fontSize: 22.5, letterSpacing: 2.0)),
          SizedBox(height: 25),
          Expanded(
            child: ListView(
              children: const [
                ProductCard(
                  productName: "Custom Hoodie",
                  productCategory: "Outerwear",
                  imagePath: "assets/images/StussyShirt.png",
                ),
                SizedBox(height: 10,),
                ProductCard(
                  productName: "Classic Cap",
                  productCategory: "Accessories",
                  imagePath: "assets/images/cap.png",
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}