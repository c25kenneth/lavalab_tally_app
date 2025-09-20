import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tally_app_lavalab/HomeScreens/ProductInfoPage.dart';

class ProductCard extends StatelessWidget {
  final String productName;
  final String productCategory;
  final String imagePath;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.productName,
    required this.productCategory,
    required this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (context) => ProductInfoPage(productName: productName, imageURL: imagePath, tags: ["vintage", "cotton"], details: {
    "Material": "100% Organic Cotton",
    "Fit": "Oversized",
    "Brand": "Lava Apparel",
    "Care": "Machine wash cold",
  }, price: 59.99, description: "Stay cozy and stylish with our classic oversized hoodie. Made from 100% organic cotton, designed for all-day comfort. Perfect for layering in any season.",)));
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              spreadRadius: 2,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                imagePath,
                width: 72,
                height: 72,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    productName,
                    style: GoogleFonts.inter(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    productCategory,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(8),
              child: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
