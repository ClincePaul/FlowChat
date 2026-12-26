import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';

class AppThemeColors {
  AppThemeColors._();

  static bool isDark(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

 //Common Colors-----------------------------------------------------------------------//
 static Color screenBgColor(BuildContext context) {
    return isDark(context) ? Colors.black : const Color.fromARGB(255, 252, 254, 255);
  }
  static Color cardColor(BuildContext context) {
    return isDark(context) ? const Color.fromARGB(255, 37, 36, 36) : Colors.white;
  }
  static Color linkColor(BuildContext context) {
    return isDark(context) ? AppColors.linkColorInDarkMode: AppColors.linkColor;
  }
   static Color lightColorTxt(BuildContext context) {
    return isDark(context) ? const Color(0xFF616161) : Colors.black54;
  }
  static Color diminishedTxt(BuildContext context) {
    return isDark(context) ? Colors.white70 : Colors.black87;
  }
  
  static Color borderColor(BuildContext context) {
     return isDark(context) ?  const Color(0xFF515151): Colors.black26;
  }


//splash screen colors ---------------------------------------------------------------//
  static Color splashScreenTxtColor(BuildContext context) {
    return isDark(context)  ? Colors.grey.shade600 : const Color(0xFFBDBDBD); 
  }

// Login Screen Colors ----------------------------------------------------------------//
  static Color loginScreenBallColor(BuildContext context) {
    return isDark(context) ? Colors.blue.withValues(alpha: 0.2) : Colors.blue.shade100.withValues(alpha: 0.55);
  }
  static Color signUpScreenOrTxtColor(BuildContext context) {
    return isDark(context) ?  Colors.grey.shade700: Colors.black38;
  }
  


  static Color appBarMenu(BuildContext context) {
    return isDark(context) ? Colors.grey.shade900:Colors.white;
  }

  static Color informationCardBgColor (BuildContext context) {
    return isDark(context) ? const Color.fromARGB(255, 37, 37, 37) : const Color.fromARGB(255, 219, 235, 248);
  }

  static Color profileAvatarBgColor(BuildContext context) {
    return isDark(context) ?  const Color.fromARGB(255, 46, 46, 46) : Colors.grey.shade100;
  }




   static Color audioPlayerInActivelineColor(BuildContext context) {
    return isDark(context) ? Colors.grey.shade800: Colors.grey.shade300;
  }

 static Color audioRecordingBorderColor(BuildContext context) {
     return isDark(context) ?  const Color(0xFF515151): Colors.black12;
  }


// Text Field Colors -------------------------------------------------------------------//
 static Color textFieldBgColor(BuildContext context) {
    return isDark(context) ? const Color.fromARGB(255, 37, 36, 36): const Color(0xFFE9EEF5);
  }
    static Color countryPickertextFieldBgColor(BuildContext context) {
    return isDark(context) ? const Color.fromARGB(255, 65, 71, 84).withValues(alpha: 0.95): const Color(0xFFE9EEF5);
  }

  static Color textFieldSuffixIconColor (BuildContext context) {
    return isDark(context) ?  Colors.grey.shade700: Colors.grey.shade500;
  }

  static Color textFieldPrefixIconColor (BuildContext context) {
    return isDark(context) ? Colors.grey.shade500 : Colors.grey.shade700;
  }

  static Color otptextFieldCursorColor (BuildContext context) {
    return isDark(context) ? Colors.grey.shade500: Colors.grey.shade800;
  }



//--------------------glass shimmer section---------------------------------------------------------------
  static Color glassShimmerBgColor (BuildContext context) {
    return isDark(context) ?   Colors.white.withValues(alpha: 0.07) : Colors.white.withValues(alpha: 0.55);
  }

  static Color shimmerPeak (BuildContext context) {
    return isDark(context) ?  Colors.white.withValues(alpha: 0.15)  : Colors.white.withValues(alpha: 0.02);
  }

  static Color shimmerFade (BuildContext context) {
    return isDark(context) ?  Colors.white.withValues(alpha: 0.06) : Colors.white.withValues(alpha: 0.12);
  }

  static Color skeltonShimmerBgColor(BuildContext context) {
    return isDark(context) ? Colors.grey.shade800 : const Color(0xFFB8B8B8);
  }
    static Color skeltonShimmerShinningColor(BuildContext context) {
    return isDark(context) ? Colors.grey.shade900 : Colors.white;
  }
//-----------------------------------------------------------------------------------------------------------
  

//--------------------app StatusBanner section---------------------------------------------------------------
  static Color appStatusBannerBgColor (BuildContext context) {
    return isDark(context) ?  const Color.fromARGB(255, 41, 44, 53).withValues(alpha: 0.96) : const Color(0xFFF3F4F6).withValues(alpha: 0.9);
  }

  static Color appStatusBannerBorderColor (BuildContext context) {
    return isDark(context) ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.05);
  }
//-----------------------------------------------------------------------------------------------------------


//--------------------app BottomSheet section---------------------------------------------------------------
  static Color appBottomSheetBgColor(BuildContext context) {
    return isDark(context) ? const Color.fromARGB(255, 41, 44, 53).withValues(alpha: 0.96) : const Color(0xFFF8FBFF);
  }

  static Color languagePickerSheetBorderColor(BuildContext context) {
    return isDark(context) ?  Colors.white24 :Colors.black26;
  }
//-----------------------------------------------------------------------------------------------------------


//--------------------app warning Dialogue Box section---------------------------------------------------------------
  static Color appWarningDialogueBgColor(BuildContext context) {
    //return isDark(context) ? const Color.fromARGB(255, 49, 49, 49).withValues(alpha: 0.95) : const Color(0xFFF8FBFF).withValues(alpha: 0.95);
    return isDark(context) ? const Color(0xFF363A45).withValues(alpha: 0.96): const Color(0xFFF8FBFF).withValues(alpha: 0.95);
  
  }

  static Color appWarningDialogueDividerColor(BuildContext context) {
    return isDark(context) ? const Color(0xFF4D4D4D) : Colors.black12;
  }
//-----------------------------------------------------------------------------------------------------------


//--------------------Img Edit section-----------------------------------------------------------------------

 static Color editAppBarIconsEnableColor(BuildContext context) {
    return isDark(context) ? Colors.white : Colors.black87; 
  }

  static Color editAppBarIconsDisableColor(BuildContext context) {
    return isDark(context) ? Colors.grey.shade600 : Colors.grey.shade400;
  }

  static Color drawToolItemButtonColor(BuildContext context) {
    return isDark(context) ? Colors.grey.shade800 : const Color.fromARGB(255, 237, 236, 236);
  }

  static Color drawToolItemIconColor(BuildContext context) {
    return isDark(context) ? Colors.grey.shade300 : Colors.grey.shade800;
  }

  static Color drawToolBorderColor(BuildContext context) {
    return isDark(context)  ? Colors.grey.shade800 : Colors.black12;
  }

  static Color drawColorCircleBorderColor(BuildContext context) {
    return isDark(context)  ? Colors.grey.shade800 : Colors.white60; 
  }

  static Color editToolItemsIconColor(BuildContext context) {
    return isDark(context)  ? Colors.grey.shade400 : Colors.black54; 
  }

   static Color actionBUttonColor(BuildContext context) {
    return isDark(context) ? Colors.grey.shade900 : Colors.grey.shade100;
  }

   static Color actionBUttonIconTextColor(BuildContext context) {
    return isDark(context) ? Colors.grey.shade400 : const Color(0xFF5F5F5F);
  }

  static Color drawToolShapeIconColor(BuildContext context) {
    return isDark(context) ? Colors.grey.shade400 : Colors.grey.shade600;
  }
  static Color curveGraphLineColor(BuildContext context) {
    return isDark(context) ? const Color.fromARGB(255, 146, 145, 145) : Colors.grey.shade400;
  }
  static Color curveGraphRgbaTextColor(BuildContext context) {
    return isDark(context) ? const Color.fromARGB(255, 146, 145, 145) : Colors.black45;
  }
 
//-----------------------------------------------------------------------------------------------------------


//--------------------Img Preview section-----------------------------------------------------------------------
static Color imgPreviewAppbarIconColor(BuildContext context) {
    return isDark(context) ? const Color(0xFFE6E6E6): const Color(0xFF424242); 
  }
  static Color imgPreviewDrawerIconColor(BuildContext context) {
    return isDark(context) ? Colors.white60: Colors.black54; 
  }
   static Color imgInfoContainerColor(BuildContext context) {
    return isDark(context) ? const Color(0xFF363A45).withValues(alpha: 0.99) : const Color(0xFFE9EEF5);
  }
//-----------------------------------------------------------------------------------------------------------

//--------------------Files Collection section-----------------------------------------------------------------------

    static Color collectionScreenBgColor(BuildContext context) {
    return isDark(context) ? Colors.black : const Color(0xFFF0F2F4);
  }
  static Color indStorageActionIconColor(BuildContext context) {
    return isDark(context)  ? Colors.grey.shade700 : Colors.grey.shade400; 
  }

//-----------------------------------------------------------------------------------------------------------

  static Color scaffoldOverlay(BuildContext context) {
    return isDark(context)
        ? Colors.black.withValues(alpha: 0.4)
        : Colors.black.withValues(alpha: 0.2);
  }
}