import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:filmexplore/config/app_constants.dart';

/// Bölüm başlıkları için widget (gradyan ile)
class SectionTitleWidget extends StatelessWidget {
  final String title;
  final TextAlign textAlign;
  final double fontSize;

  const SectionTitleWidget({
    Key? key,
    required this.title,
    this.textAlign = TextAlign.left,
    this.fontSize = AppConstants.fontSizeTitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => LinearGradient(
        colors: const [Color(0xFF8B5CF6), Color(0xFF22D3EE)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(bounds),
      child: Text(
        title,
        style: GoogleFonts.plusJakartaSans(
          fontSize: fontSize,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
        textAlign: textAlign,
      ),
    );
  }
}
