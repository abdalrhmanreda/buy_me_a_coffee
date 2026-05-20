import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  final double? letterSpacing;
  final double? height;
  final TextDecoration? decoration;
  final String fontFamily;
  final bool underline;
  final bool bold;

  const AppText(
    this.text, {
    Key? key,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.maxLines,
    this.overflow,
    this.textAlign,
    this.letterSpacing,
    this.height,
    this.decoration,
    this.fontFamily = 'Exo2',
    this.underline = false,
    this.bold = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textStyle = GoogleFonts.exo2(
      fontSize: fontSize,
      fontWeight: bold ? FontWeight.w700 : fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
      decoration: underline ? TextDecoration.underline : decoration,
    );

    return Text(
      text,
      style: textStyle,
      maxLines: maxLines,
      overflow: overflow,
      textAlign: textAlign,
    );
  }
}

class AppHeading extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight fontWeight;
  final Color? color;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;

  const AppHeading(
    this.text, {
    Key? key,
    this.fontSize = 24,
    this.fontWeight = FontWeight.w700,
    this.color,
    this.maxLines,
    this.overflow,
    this.textAlign,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppText(
      text,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      maxLines: maxLines,
      overflow: overflow,
      textAlign: textAlign,
      bold: true,
    );
  }
}

class AppSubheading extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight fontWeight;
  final Color? color;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;

  const AppSubheading(
    this.text, {
    Key? key,
    this.fontSize = 18,
    this.fontWeight = FontWeight.w600,
    this.color,
    this.maxLines,
    this.overflow,
    this.textAlign,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppText(
      text,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      maxLines: maxLines,
      overflow: overflow,
      textAlign: textAlign,
      bold: true,
    );
  }
}

class AppBodyText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight fontWeight;
  final Color? color;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;

  const AppBodyText(
    this.text, {
    Key? key,
    this.fontSize = 14,
    this.fontWeight = FontWeight.w400,
    this.color,
    this.maxLines,
    this.overflow,
    this.textAlign,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppText(
      text,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      maxLines: maxLines,
      overflow: overflow,
      textAlign: textAlign,
    );
  }
}
