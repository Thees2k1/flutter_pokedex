import 'package:flutter/material.dart';

class AppTheme {
  // Light Theme
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.background,
    textTheme: AppTextStyles.textTheme,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
    ),
  );

  // Dark Theme
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: Colors.black,
    textTheme: AppTextStyles.textThemeDark,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
    ),
  );
}

// Define Colors
class AppColors {
  static const Color primary = Color(0xFFDC0A2D); // PokeRed
  static const Color text = Color(0xFF333333);
  static const Color textDark = Color(0xffFFFFFF);

  // Type Colors
  static const Color bug = Color(0xFFA7B723);
  static const Color dark = Color(0xFF75574C);
  static const Color dragon = Color(0xFF7037FF);
  static const Color electric = Color(0xFFF9CF30);
  static const Color fairy = Color(0xFFE69EAC);
  static const Color fighting = Color(0xFFC12239);
  static const Color fire = Color(0xFFF57D31);
  static const Color flying = Color(0xFFA891EC);
  static const Color ghost = Color(0xFF70559B);
  static const Color normal = Color(0xFFAAA67F);
  static const Color grass = Color(0xFF74CB48);
  static const Color ground = Color(0xFFDEC16B);
  static const Color ice = Color(0xFF9AD6DF);
  static const Color poison = Color(0xFFA43E9E);
  static const Color psychic = Color(0xFFFB5584);
  static const Color rock = Color(0xFFB69E31);
  static const Color steel = Color(0xFFB7B9D0);
  static const Color water = Color(0xFF6493EB);

  // Grayscale
  static const Color darkGray = Color(0xFF212121);
  static const Color mediumGray = Color(0xFF666666);
  static const Color lightGray = Color(0xFFE0E0E0);
  static const Color background = Color(0xFFEFEFEF);
  static const Color white = Color(0xFFFFFFFF);
}

class AppShadows {
  static const BoxShadow dropShadowSmall = BoxShadow(
    color: Color.fromARGB(51, 0, 0, 0), // More prominent shadow
    blurRadius: 3, // 6dp shadow
    spreadRadius: 1,
    offset: Offset(0, 1),
  );

  static const BoxShadow dropShadowLarge = BoxShadow(
    color: Color.fromARGB(51, 0, 0, 0), // More prominent shadow
    blurRadius: 12, // 6dp shadow
    spreadRadius: 3,
    offset: Offset(0, 3),
  );

  static const List<BoxShadow> dropShadows = [
    dropShadowSmall,
    dropShadowLarge,
  ];

  static const BoxShadow inner = BoxShadow(
    color: Colors.black26, // rgba(0, 0, 0, 0.25)
    blurRadius: 3, // 3px blur radius
    spreadRadius: 1, // 1px spread radius
    offset: Offset(0, 1), // Moves shadow down by 1px
  );
}

class AppTextStyles {
  // Header
  static const TextStyle headline = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    height: 1.33, // 32px line height
    color: AppColors.text,
  );

  static const TextStyle subtitle3 = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.bold,
    height: 1.6, // 16px line height
    color: AppColors.text,
  );

  static const TextStyle subtitle1 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    height: 1.14, // 16px line height
    color: AppColors.text,
  );

  static const TextStyle subtitle2 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    height: 1.33, // 16px line height
    color: AppColors.text,
  );

  // Body
  static const TextStyle body1 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    height: 1.14, // 16px line height
    color: AppColors.text,
  );

  static const TextStyle body2 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    height: 1.33, // 16px line height
    color: AppColors.text,
  );

  static const TextStyle body3 = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.normal,
    height: 1.6, // 16px line height
    color: AppColors.text,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 8,
    fontWeight: FontWeight.normal,
    height: 1.5, // 12px line height
    color: AppColors.text,
  );

  // Light Theme
  static const TextTheme textTheme = TextTheme(
    headlineLarge: headline,
    titleLarge: subtitle1,
    titleMedium: subtitle2,
    titleSmall: subtitle3,
    bodyLarge: body1,
    bodyMedium: body2,
    bodySmall: body3,
    labelSmall: caption,
  );

  // Dark Theme
  static final TextTheme textThemeDark = TextTheme(
    headlineLarge: headline.copyWith(color: Colors.white),
    titleLarge: subtitle1.copyWith(color: Colors.white),
    titleMedium: subtitle2.copyWith(color: Colors.white),
    titleSmall: subtitle3.copyWith(color: Colors.white),
    bodyLarge: body1.copyWith(color: Colors.white70),
    bodyMedium: body2.copyWith(color: Colors.white70),
    bodySmall: body3.copyWith(color: Colors.white70),
    labelSmall: caption.copyWith(color: Colors.white70),
  );
}
