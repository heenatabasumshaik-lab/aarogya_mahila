import 'package:translator/translator.dart';

final translator = GoogleTranslator();

Future<String> translateText(String text, String langCode) async {
  if (langCode == 'en') return text; // no translation needed
  var translation = await translator.translate(text, to: langCode);
  return translation.text;
}