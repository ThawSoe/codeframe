import 'package:get/get.dart';
import 'package:code_frame/core/localization/languages/en_us.dart';
import 'package:code_frame/core/localization/languages/mm_mm.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {'en_US': enUS, 'mm_MM': mmMM};
}
