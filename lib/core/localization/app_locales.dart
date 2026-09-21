import 'package:flutter/material.dart';

class AppLocales {
  const AppLocales._();

  static const Locale en = Locale('en');
  static const Locale vi = Locale('vi');

  static const List<Locale> supported = [en, vi];
  static const Locale fallback = vi;
  static const String translationsPath = 'assets/translations';
}
