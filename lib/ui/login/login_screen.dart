import 'package:flutter/material.dart';
import 'package:my_travaly_task/core/bases/base_stateful_widget_state.dart';
import 'package:my_travaly_task/core/colors/app_colors.dart';
import 'package:my_travaly_task/core/constants/assets_paths.dart';
import 'package:my_travaly_task/ui/login/manager/login_screen_view_model.dart';

import '../../core/di/di.dart' show getIt;

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends BaseStatefulWidgetState<LoginScreen> {

  LoginScreenViewModel loginScreenViewModel = getIt.get<LoginScreenViewModel>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(child: Image.asset(AssetsPaths.loginPana)),
            Expanded(
              child: Padding(
                padding: const EdgeInsetsGeometry.symmetric(horizontal: 16,vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "Sign in to explore hotels easily!",
                      textAlign: TextAlign.left,
                      style: theme.textTheme.titleLarge!.copyWith(fontSize: 20),
                    ),
                    const SizedBox(height: 40,),
                    ElevatedButton(
                      onPressed: () {
                        loginScreenViewModel.googleSignIn();
                      },
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(AppColors.gray),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.baseline,
                                  baseline: TextBaseline.ideographic,
                                  child: Image.asset(
                                    AssetsPaths.googleLogo,
                                    width: 25,
                                  ),
                                ),
                                TextSpan(
                                  text: " Google",
                                  style: theme.textTheme.labelLarge!.copyWith(
                                    fontSize: 24,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
