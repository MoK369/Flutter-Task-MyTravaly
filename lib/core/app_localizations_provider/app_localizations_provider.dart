import 'dart:ui';

import 'package:injectable/injectable.dart';
import 'package:my_travaly_task/core/l10n/app_localizations.dart';

@module
abstract class AppLocalizationsProvider {
  @preResolve
  Future<AppLocalizations> provider() {
    return AppLocalizations.delegate.load(const Locale('en'));
  }
}
