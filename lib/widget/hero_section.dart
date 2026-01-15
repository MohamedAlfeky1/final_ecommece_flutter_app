import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  final String image;
  const HeroSection({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: const Color(0xFF635BFF),
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Get Winter Discount",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              SizedBox(height: 5),
              Text(
                "20% Off",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5),
              Text(
                "For Childern",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ],
          ),
          Image.asset(
            image,
            height: 120,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}