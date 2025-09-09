import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:task/core/routing/page_router.dart';
import 'package:task/features/web_view/web_view_view.dart';

import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginStateInit());
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  String phoneCode = 'eg';
  bool isPasswordShown = false;

  void onPassShowClicked() {
    isPasswordShown = !isPasswordShown;
    emit(OnPassShowClicked());
  }

  final Map<String, String> validData = {
    "PhoneNumber": "1148371185",
    "Password": "futuresolutionsdev",
  };

  void login() {
    if (phoneController.text.trim() == validData["PhoneNumber"] &&
        passwordController.text.trim() == validData["Password"]) {
      final context = MagicRouter.currentContext;
      if (context != null) {
        ScaffoldMessenger.of(MagicRouter.currentContext!).showSnackBar(
          const SnackBar(content: Text(" لقد تم تسجيل الدخول بنجاح ")),
        );
        MagicRouter.navigateTo(WebViewPage());
      }
    } else {
      final context = MagicRouter.currentContext;
      if (context != null) {
        ScaffoldMessenger.of(
          MagicRouter.currentContext!,
        ).showSnackBar(const SnackBar(content: Text("غير مسموح")));
      }
    }
  }
}
