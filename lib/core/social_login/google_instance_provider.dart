import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:my_travaly_task/core/methods/only_debug_print.dart';

import '../constants/dot_env_keys.dart';

@module
abstract class GoogleInstanceProvider {
  @preResolve
  Future<GoogleSignIn> provider() async {
    GoogleSignIn googleSignIn = GoogleSignIn.instance;
    onlyDebugPrint(dotenv.get(DotEnvKeys.androidClientID));
    onlyDebugPrint("inside instance provider");
    await googleSignIn.initialize(
      clientId: dotenv.get(DotEnvKeys.androidClientID),
      serverClientId: dotenv.get(DotEnvKeys.webClientID),
    );
    return googleSignIn;
  }
}
