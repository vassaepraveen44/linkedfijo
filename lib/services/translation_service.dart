// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TranslationService extends Translations {
  static const String LANGUAGE_KEY = 'language_key';
  static const String ENGLISH = 'en';
  static const String HINDI = 'hi';
  static const String TELUGU = 'te';

  static const Locale ENGLISH_LOCALE = Locale('en', 'US');
  static const Locale HINDI_LOCALE = Locale('hi', 'IN');
  static const Locale TELUGU_LOCALE = Locale('te', 'IN');

  static final List<Locale> supportedLocales = [
    ENGLISH_LOCALE,
    HINDI_LOCALE,
    TELUGU_LOCALE,
  ];

  static final Map<String, Map<String, String>> translationsKeys = {
    'en_US': {
      'enterPhoneNumber': 'Enter Phone Number',
      'login': 'Login',
      'welcomeBack': 'Welcome back! We missed you',
      'namaste': 'Namaste!',
      'termsText': 'By Logging , You are agreeing with our ',
      'termsOfUse': 'Terms of use',
      'privacyPolicy': 'privacy policy',
      'invalidPhone': 'Please enter a valid 10‑digit mobile number',
      'verifyOtp': 'Verify OTP here',
      'resendPrompt': "Didn't receive the code? ",
      'resend': 'Resend',
      'verify': 'Verify',
      'select_language': 'Select Your Language',
      'next': 'Next',
      'english': 'English',
      'telugu': 'Telugu',
      'hindi': 'Hindi',
      'timer_text': '{} seconds',
    },
    'hi_IN': {
      'enterPhoneNumber': 'फोन नंबर दर्ज करें',
      'login': 'लॉगिन',
      'welcomeBack': 'वापसी पर स्वागत है! हमें आपकी याद आई',
      'namaste': 'नमस्ते!',
      'termsText': 'लॉग इन करके, आप हमारी ',
      'termsOfUse': 'उपयोग की शर्तों',
      'privacyPolicy': 'गोपनीयता नीति',
      'invalidPhone': 'कृपया एक मान्य 10-अंकीय मोबाइल नंबर दर्ज करें',
      'verifyOtp': 'यहां ओटीपी सत्यापित करें',
      'resendPrompt': 'कोड प्राप्त नहीं हुआ?',
      'resend': 'पुनः भेजें',
      'verify': 'सत्यापित करें',
      'select_language': 'अपनी भाषा चुनें',
      'next': 'आगे बढ़ें',
      'english': 'अंग्रेज़ी',
      'telugu': 'तेलुगु',
      'hindi': 'हिंदी',
      'timer_text': '{} सेकंड',
    },
    'te_IN': {
      'enterPhoneNumber': 'ఫోన్ నంబర్‌ను నమోదు చేయండి',
      'login': 'ప్రవేశించండి',
      'welcomeBack': 'మళ్లీ స్వాగతం! మేము మిమ్మల్ని మిస్ అయ్యాం',
      'namaste': 'నమస్తే!',
      'termsText': 'లాగిన్ ద్వారా, మీరు మా ',
      'termsOfUse': 'వినియోగ నిబంధనలు',
      'privacyPolicy': 'గోప్యతా విధానం',
      'invalidPhone': 'దయచేసి సరైన 10-అంకెల మొబైల్ నంబర్‌ను నమోదు చేయండి',
      'verifyOtp': 'ఇక్కడ OTP ని ధృవీకరించండి',
      'resendPrompt': 'కోడ్ అందలేదా?',
      'resend': 'మళ్లీ పంపు',
      'verify': 'ధృవీకరించు',
      'select_language': 'మీ భాషను ఎంచుకోండి',
      'next': 'తదుపరి',
      'english': 'ఆంగ్లం',
      'telugu': 'తెలుగు',
      'hindi': 'హిందీ',
      'timer_text': '{} సెకన్లు',
    },
  };

  @override
  Map<String, Map<String, String>> get keys => translationsKeys;

  static String getLocaleName(String localeKey) {
    switch (localeKey) {
      case ENGLISH:
        return 'English';
      case HINDI:
        return 'Hindi';
      case TELUGU:
        return 'Telugu';
      default:
        return 'English';
    }
  }

  static Locale getLocaleFromString(String localeKey) {
    switch (localeKey) {
      case ENGLISH:
        return ENGLISH_LOCALE;
      case HINDI:
        return HINDI_LOCALE;
      case TELUGU:
        return TELUGU_LOCALE;
      default:
        return ENGLISH_LOCALE;
    }
  }

  static Future<void> saveLanguage(String language) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(LANGUAGE_KEY, language);
  }

  static Future<String> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(LANGUAGE_KEY) ?? ENGLISH;
  }

  static Future<void> changeLocale(String languageCode) async {
    final locale = getLocaleFromString(languageCode);
    await saveLanguage(languageCode);
    Get.updateLocale(locale);
  }
}
