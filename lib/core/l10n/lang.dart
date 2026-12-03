

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LangController extends ChangeNotifier {
  static const _key = 'lang_v1';

  SharedPreferences? _prefs;
  String? _override;

  void load(SharedPreferences prefs) {
    _prefs = prefs;
    final v = prefs.getString(_key);
    _override = (v == 'ar' || v == 'en') ? v : null;
  }

  String get code => _override ?? 'ar';
  bool get isAr => code == 'ar';
  Locale get locale => isAr ? const Locale('ar', 'EG') : const Locale('en');
  TextDirection get dir => isAr ? TextDirection.rtl : TextDirection.ltr;

  void toggle() {
    _override = isAr ? 'en' : 'ar';
    _prefs?.setString(_key, _override!);
    notifyListeners();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      void rebuild(Element e) {
        e.markNeedsBuild();
        e.visitChildren(rebuild);
      }

      WidgetsBinding.instance.rootElement?.visitChildren(rebuild);
    });
  }
}

final lang = LangController();

String tr(String ar, String en) => lang.isAr ? ar : en;
