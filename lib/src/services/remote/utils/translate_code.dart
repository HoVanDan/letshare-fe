import 'package:letshare/src/generated/l10n.dart';

const String all = 'ALL';

extension StringCodeExt on String {
  String? get pathTranslate {
    switch (this) {
      case all:
        return S.current.txtAll;
    }
    return this;
  }
}
