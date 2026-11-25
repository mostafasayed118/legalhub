import 'package:material_ui/material_ui.dart';

abstract interface class LocaleStore {
  Future<Locale?> read();
  Future<void> write(Locale locale);
}
