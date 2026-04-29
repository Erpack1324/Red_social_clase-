import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/post_list_screen.dart';

void main() {
  runApp(const RedSocialApp());
}

class RedSocialApp extends StatelessWidget {
  const RedSocialApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF0A66C2);
    const accent = Color(0xFF004182);
    const surface = Color(0xFFF3F6F8);
    const card = Color(0xFFFFFFFF);
    const textMain = Color(0xFF111827);
    const textMuted = Color(0xFF6B7280);
    const border = Color(0xFFE5E7EB);

    final baseTheme = ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: primary,
        secondary: accent,
        surface: surface,
      ),
      scaffoldBackgroundColor: surface,
      textTheme: GoogleFonts.loraTextTheme().copyWith(
        titleLarge: GoogleFonts.lora(
          fontWeight: FontWeight.w700,
          color: textMain,
        ),
        titleMedium: GoogleFonts.lora(
          fontWeight: FontWeight.w600,
          color: textMain,
        ),
        bodyLarge: GoogleFonts.inter(
          fontWeight: FontWeight.w500,
          color: textMain,
        ),
        bodyMedium: GoogleFonts.inter(color: textMain),
        bodySmall: GoogleFonts.inter(color: textMuted),
        labelLarge: GoogleFonts.inter(fontWeight: FontWeight.w600),
      ),
      cardTheme: const CardThemeData(
        color: card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
          side: BorderSide(color: border),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: card,
        surfaceTintColor: card,
        elevation: 0,
        titleTextStyle: GoogleFonts.lora(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: textMain,
        ),
        iconTheme: const IconThemeData(color: accent),
      ),
      dividerColor: border,
      chipTheme: ChipThemeData(
        backgroundColor: surface,
        disabledColor: surface,
        selectedColor: surface,
        labelStyle: GoogleFonts.inter(
          fontWeight: FontWeight.w500,
          color: textMuted,
        ),
        side: const BorderSide(color: border),
        shape: const StadiumBorder(),
      ),
    );

    return MaterialApp(
      title: 'Red Social',
      debugShowCheckedModeBanner: false,
      theme: baseTheme,
      home: const PostListScreen(),
    );
  }
}
