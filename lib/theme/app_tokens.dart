import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppSpacing {
  static const double xs  = 4;
  static const double sm  = 8;
  static const double md  = 12;
  static const double lg  = 16;
  static const double xl  = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 48;

  static const EdgeInsets pageHorizontal = EdgeInsets.symmetric(horizontal: 20);
  static const EdgeInsets pageAll        = EdgeInsets.all(20);
  static const EdgeInsets cardPadding    = EdgeInsets.all(16);
  static const EdgeInsets listRowPadding = EdgeInsets.symmetric(horizontal: 14, vertical: 12);
}

class AppRadius {
  // Matches PT design: rXs=6, rSm=8, rMd=12, rLg=16, rXl=22, rPill=999
  static const double xs   = 6;
  static const double sm   = 8;
  static const double md   = 12;
  static const double lg   = 16;
  static const double xl   = 22;
  static const double pill = 999;

  static BorderRadius get card   => BorderRadius.circular(lg);
  static BorderRadius get input  => BorderRadius.circular(md);
  static BorderRadius get button => BorderRadius.circular(md);
  static BorderRadius get tag    => BorderRadius.circular(pill);
  static BorderRadius get sheet  => const BorderRadius.vertical(top: Radius.circular(xl));
}

class AppType {
  static const String sans = 'Inter';
  static const String mono = 'JetBrainsMono';

  static const TextStyle h1 = TextStyle(
    fontSize: 28, fontWeight: FontWeight.w700, letterSpacing: -0.03 * 28, height: 1.1,
  );
  static const TextStyle h2 = TextStyle(
    fontSize: 22, fontWeight: FontWeight.w700, letterSpacing: -0.025 * 22,
  );
  static const TextStyle h3 = TextStyle(
    fontSize: 17, fontWeight: FontWeight.w600, letterSpacing: -0.01 * 17,
  );

  static const TextStyle body    = TextStyle(fontSize: 14, height: 1.5);
  static const TextStyle small   = TextStyle(fontSize: 13);
  static const TextStyle caption = TextStyle(fontSize: 12);

  static TextStyle get monoLabel => GoogleFonts.jetBrainsMono(
    fontSize: 10, letterSpacing: 0.16 * 10, fontWeight: FontWeight.w500,
  );
  static TextStyle get monoTiny => GoogleFonts.jetBrainsMono(
    fontSize: 9, letterSpacing: 0.10 * 9, fontWeight: FontWeight.w400,
  );
  static TextStyle get monoNumber => GoogleFonts.jetBrainsMono(
    fontSize: 20, fontWeight: FontWeight.w700, letterSpacing: -0.02 * 20,
  );
}

class AppShadow {
  static const List<BoxShadow> accentGlow = [
    BoxShadow(
      color: Color(0x59A3E635),
      blurRadius: 14,
      offset: Offset(0, 4),
    ),
  ];
  static const List<BoxShadow> sm = [
    BoxShadow(color: Color(0x0A000000), blurRadius: 2, offset: Offset(0, 1)),
  ];
  static const List<BoxShadow> md = [
    BoxShadow(color: Color(0x14000000), blurRadius: 16, offset: Offset(0, 4)),
  ];
}
