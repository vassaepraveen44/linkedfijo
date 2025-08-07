import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';

class ThemeConstants {
  // Light theme colors
  static const Color primaryColorLight = Color(0xFF3F51B5);
  static const Color accentColorLight = Color(0xFFFF4081);
  static const Color backgroundColorLight = Color(0xFFF5F5F5);
  static const Color surfaceColorLight = Colors.white;
  static const Color errorColorLight = Color(0xFFB00020);
  static const Color textColorLight = Color(0xFF212121);
  static const Color secondaryTextColorLight = Color(0xFFB0B0B0);

  // Dark theme colors
  static const Color primaryColorDark = Color(0xFF9FA8DA);
  static const Color accentColorDark = Color(0xFFFF80AB);
  static const Color backgroundColorDark = Color(0xFF121212);
  static const Color surfaceColorDark = Color(0xFF1E1E1E);
  static const Color errorColorDark = Color(0xFFCF6679);
  static const Color textColorDark = Color(0xFFFFFFFF);
  static const Color secondaryTextColorDark = Color(0xFF757575);
  static const Color whiteBackgroundCLR = Colors.white;
  static const Color blackColor = Colors.black;
  // Font sizes
  static const double fontSizeSmall = 12.0;
  static const double fontSizeRegular = 14.0;
  static const double fontSizeMedium = 16.0;
  static const double fontSizeLarge = 20.0;
  static const double fontSizeExtraLarge = 24.0;

  // Padding and margins
  static const double paddingSmall = 8.0;
  static const double paddingRegular = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingExtraLarge = 32.0;

  // Border radius
  static const double borderRadiusSmall = 4.0;
  static const double borderRadiusRegular = 8.0;
  static const double borderRadiusLarge = 16.0;
  static const double borderRadiusExtraLarge = 24.0;

  static const LinearGradient kAppGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFADA0FF), // #ADA0FF
      Color(0xFF4B3ABC), // #4B3ABC
    ],
  );

  static const LinearGradient appliedJobsBackgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFCEFCEF), // #ADA0FF
      Color(0xFF97F9DE), // #4B3ABC
    ],
  );

  static LinearGradient containerBackgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      const Color(0xFFADA0FF), // #ADA0FF with 0.1 opacity
      const Color(0xFF4B3ABC), // #4B3ABC with 0.1 opacity
    ].map((color) => color.withOpacity(0.1)).toList(),
  );

  static LinearGradient savedJobsBackgroundGradient = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFFCCD4F8), // #ADA0FF with 0.1 opacity
        Color(0xFFA9B8FB), // #4B3ABC with 0.1 opacity
      ]);

  static const BoxShadow customBoxShadow = BoxShadow(
    color: Colors.black12,
    blurRadius: 6,
    offset: Offset(0, 3),
  );

  static const Color primary = Color(0xFF6A3DE8);
  static const Color secondary = Color(0xFF32C5FF);
  static const Color accent = Color(0xFF6A3DE8);
  static const Color background = Color(0xFFF5F5F5);
  static const Color cardBackground = Colors.white;
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textLight = Color(0xFF999999);
  static const Color starYellow = Color(0xFFFFD700);
  static const Color greytext = Color(0xFF7C7C7C);
  static const Color callcolor = Color(0xFF28A43B);
  static const Color logoutred = Color(0xFFC29090);

  // static const greytxtcolor =
  static LinearGradient greyAppGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      ThemeConstants.colorgreyshade50, // #ADA0FF
      ThemeConstants.colorgreyshade50, // #ADA0FF
      // #4B3ABC
    ],
  );

//===== job portal
  static const Color filterBorder = Color(0xFF525252);
  static const Color filterText = Color(0xFF7C7C7C);
  static const Color postStatusColor = Color(0xFF35AD4A);
  static const Color urgentHiringBgColor = Color.fromARGB(255, 240, 218, 210);
  static const Color jobHiglightText = Color(0xFFF57C00);
  static Color colorgreyshade50 = Colors.grey.shade50;
  static Color colorgreyshade100 = Colors.grey.shade100;
  static Color colorgreyshade200 = Colors.grey.shade200;
  static const Color appliejobstextcolr = Color(0xFF500B481);
  static const Color savedjobstextcolr = Color(0xFF2344E6);

  static const Color bordercolor =
      Color(0xFFE0E0E0); // Equivalent to Colors.grey[300]

  //transparent status bar
  static const SystemUiOverlayStyle kTransparentStatusBar =
      SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  );

  //transparent app bar
  static var transparentAppBar = AppBar(
    automaticallyImplyLeading: false,
    toolbarHeight: 0,
    elevation: 0,
    systemOverlayStyle: ThemeConstants.kTransparentStatusBar,
  );

  //job prefrences
  static const Color numberTextColor = Color(0xFF2F2E2E);
  static const Color updateEmailText = Color(0xFF0DB629);
  static const Color addingColor = Color(0xFF0DB629);

// work experience

  static const Color hintTextColor = Color(0xFFADADAD);
  static const Color textFeildFillColor = Color(0xFFFFFBFF);
  static const Color textFeildBorder = Color(0xFFD0D0D0);

  //jobapplied

  static const Color appliedProgressGreen = Color(0xFFF16AE30);

  static BoxDecoration gradientBorderDecoration = BoxDecoration(
    gradient: containerBackgroundGradient,
    borderRadius: const BorderRadius.all(Radius.circular(20)),
    border: const GradientBoxBorder(
      gradient: kAppGradient,
      width: 1,
    ),
  );

  static LinearGradient greenGradient = LinearGradient(
    colors: [Colors.green.shade300, Colors.green.shade500],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  //hometutor profile
  static const Color activeOnStatus = Color(0xFF22C55E);
  static const Color chatbuttonClr = Color(0xFF0084FF);
  static const Color callbuttonclr = Color(0xFF4CD964);

  //slider
  static const Color sliderDeactiveColor = Color(0xFFD9D9D9);
}
