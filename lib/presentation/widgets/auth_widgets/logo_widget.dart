import "package:flutter/material.dart";
import "../../../core/constants/assets/images_assets.dart";

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 50),
      child: AspectRatio(
        aspectRatio: 3/2
        , // Maintain logo aspect ratio (adjust as needed)
        child: Image.asset(
          ImageAsset.logo,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
        ),
      ),
    );
  }
}