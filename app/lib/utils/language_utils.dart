import 'package:domain/domain.dart';
import 'package:resources/resources.dart';


extension LanguageCodeExt on LanguageCode {
  String get displayText {
    switch (this) {
      case LanguageCode.en:
        return S.current.english;
    }
  }

  
}
