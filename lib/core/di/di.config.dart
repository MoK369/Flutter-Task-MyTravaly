// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:injectable/injectable.dart' as _i526;

import '../../ui/login/manager/login_screen_view_model.dart' as _i824;
import '../app_localizations_provider/app_localizations_provider.dart' as _i984;
import '../l10n/app_localizations.dart' as _i209;
import '../social_login/google_instance_provider.dart' as _i989;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appLocalizationsProvider = _$AppLocalizationsProvider();
    final googleInstanceProvider = _$GoogleInstanceProvider();
    await gh.factoryAsync<_i209.AppLocalizations>(
      () => appLocalizationsProvider.provider(),
      preResolve: true,
    );
    await gh.factoryAsync<_i116.GoogleSignIn>(
      () => googleInstanceProvider.provider(),
      preResolve: true,
    );
    gh.factory<_i824.LoginScreenViewModel>(
      () => _i824.LoginScreenViewModel(gh<_i116.GoogleSignIn>()),
    );
    return this;
  }
}

class _$AppLocalizationsProvider extends _i984.AppLocalizationsProvider {}

class _$GoogleInstanceProvider extends _i989.GoogleInstanceProvider {}
