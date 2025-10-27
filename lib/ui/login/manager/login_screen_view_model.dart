import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:my_travaly_task/core/methods/only_debug_print.dart';

@injectable
class LoginScreenViewModel extends ChangeNotifier {

  final GoogleSignIn _googleSignIn;

  LoginScreenViewModel(this._googleSignIn);


  void googleSignIn() async{
    try{
      await _googleSignIn.signOut();
      GoogleSignInAccount? googleUser = await _googleSignIn.authenticate();
      print(googleUser.toString());

    }catch(e){
      onlyDebugPrint(e);
    }
  }
}
