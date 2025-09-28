import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/UI/home_screen/widgets/custem_text_form_field.dart';
import 'package:event_planning_app/provider/app_provider_language.dart';
import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_route.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:provider/provider.dart';

import '../../home_screen/widgets/custem_Elevated_Button.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool showPassword = false;
  bool checkLanguage = false;
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    var language = Provider.of<AppProviderLanguage>(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: sizeWidth * 0.02),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Image.asset(AppAssets.loginLogo),
                  SizedBox(height: sizeHeight * 0.02),
                  CustemTextFormField(
                    keyboardType: TextInputType.emailAddress,
                    text: "login.email".tr(),
                    prefixIcon: Image.asset(
                      AppAssets.iconEmail,
                      color: Theme.of(context).cardColor,
                    ),

                    hintStyleText:
                        Theme.of(context).textTheme.labelLarge as TextStyle,
                    styleText: Theme.of(context).textTheme.labelSmall,
                    borderSideColor: Theme.of(context).canvasColor,
                    validatorfancetion: (val) {
                      if (val!.trim().isEmpty || val == null) {
                        return "login.errorEmail".tr();
                      }
                      final bool emailValid = RegExp(
                        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                      ).hasMatch(val);
                      if (!emailValid) {
                        return "login.validEmail".tr();
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: sizeHeight * 0.02),
                  CustemTextFormField(
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: !showPassword,
                    text: "login.password".tr(),
                    prefixIcon: Image.asset(
                      AppAssets.iconPassword,
                      color: Theme.of(context).cardColor,
                    ),
                    hintStyleText:
                        Theme.of(context).textTheme.labelLarge as TextStyle,
                    styleText: Theme.of(context).textTheme.labelSmall,
                    borderSideColor: Theme.of(context).canvasColor,
                    suffixIcon: IconButton(
                      onPressed: () {
                        showPassword = !showPassword;
                        setState(() {});
                      },
                      icon: Icon(
                        showPassword ? Icons.visibility : Icons.visibility_off,
                        color: Theme.of(context).cardColor,
                      ),
                    ),
                    validatorfancetion: (val) {
                      if (val!.trim().isEmpty || val == null) {
                        return "login.errorPassword".tr();
                      }
                      final bool passwordValid = RegExp(
                        r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d!@#\$&*~]{8,}$',
                      ).hasMatch(val);
                      if (val.length < 8) {
                        return "login.validPassword".tr();
                      }
                      if (!passwordValid) {
                        return "login.errorPassword8".tr();
                      }

                      return null;
                    },
                  ),
                  SizedBox(height: sizeHeight * 0.02),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: () {},
                        child: Text(
                          "login.forgetPassword".tr(),
                          style: AppStyle.boldItalic16primary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: sizeHeight * 0.02),
                  CustemElevatedButton(
                    text: "login.login".tr(),
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoute.homeRoute,
                        );
                      }
                    },
                  ),
                  SizedBox(height: sizeHeight * 0.02),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "login.account".tr(),
                        style: AppStyle.medium16black.copyWith(
                          color: Theme.of(context).cardColor,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoute.registerRoute);
                        },
                        child: Text(
                          "login.create".tr(),
                          style: AppStyle.boldItalic16primary,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: AppColors.primaryLight,
                          indent: sizeWidth * 0.06,
                          endIndent: sizeWidth * 0.04,
                        ),
                      ),
                      Text("login.or".tr(), style: AppStyle.medium16primary),
                      Expanded(
                        child: Divider(
                          color: AppColors.primaryLight,
                          indent: sizeWidth * 0.06,
                          endIndent: sizeWidth * 0.04,
                        ),
                      ),
                    ],
                  ),
                  CustemElevatedButton(
                    text: "",
                    checkIcon: true,
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AppAssets.googleImage),
                        SizedBox(width: sizeWidth * 0.02),
                        Text(
                          "login.loginGoogle".tr(),
                          style: AppStyle.medium20primary,
                        ),
                      ],
                    ),
                  ),
                  FlutterSwitch(
                    value: context.locale.languageCode == 'ar',
                    toggleSize: 40,
                    borderRadius: 50,
                    padding: 3,
                    activeToggleColor: AppColors.primaryLight,
                    inactiveToggleColor: AppColors.primaryLight,
                    inactiveIcon: Image.asset(AppAssets.lrFalse),
                    activeIcon: Image.asset(AppAssets.egTrue),
                    activeColor: AppColors.transparentColor,
                    inactiveColor: AppColors.transparentColor,
                    switchBorder: Border.all(
                      color: AppColors.primaryLight,
                      width: 2,
                    ),
                    onToggle: (val) {
                      if (val == true) {
                        context.setLocale(Locale('ar'));
                        language.checkLanguage('ar');
                      } else {
                        context.setLocale(Locale('en'));
                        language.checkLanguage('en');
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
