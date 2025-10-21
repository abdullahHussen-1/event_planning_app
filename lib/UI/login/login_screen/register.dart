import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/fire_base/fire_base_online_utils.dart';
import 'package:event_planning_app/model/model_users.dart';
import 'package:event_planning_app/provider/app_provider_language.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_route.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:provider/provider.dart';

import '../../../provider/user_provider.dart';
import '../../../utils/app_assets.dart';
import '../../../utils/dialog_utils.dart';
import '../../home_screen/widgets/custem_Elevated_Button.dart';
import '../../home_screen/widgets/custem_text_form_field.dart';

class Register extends StatefulWidget {
  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  bool showPassword = false;
  bool showRePassword = false;
  bool checkLanguage = false;
  final formKey = GlobalKey<FormState>();
  TextEditingController password = TextEditingController(text: "12345678*A#");
  TextEditingController rePassword = TextEditingController(text: "12345678*A#");
  TextEditingController name = TextEditingController(text: "Abdullah");
  TextEditingController email = TextEditingController(
    text: "abdullah@gmail.com",
  );

  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    var language = Provider.of<AppProviderLanguage>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: Text("register.registe".tr(), style: AppStyle.medium20primary),
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.primaryLight),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: sizeWidth * 0.02),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                Image.asset(AppAssets.loginLogo),
                SizedBox(height: sizeHeight * 0.02),
                CustemTextFormField(
                  controller: name,
                  text: "register.name".tr(),
                  prefixIcon: Image.asset(
                    AppAssets.nameIcon,
                    color: Theme.of(context).cardColor,
                  ),

                  hintStyleText:
                      Theme.of(context).textTheme.labelLarge as TextStyle,
                  styleText: Theme.of(context).textTheme.labelSmall,
                  borderSideColor: Theme.of(context).canvasColor,
                  validatorfancetion: (text) {
                    if (text!.trim().isEmpty || text == null) {
                      return "register.errorName".tr();
                    }
                    if (text.length < 3) {
                      return "register.errorNameLeast3".tr();
                    }

                    return null;
                  },
                ),
                SizedBox(height: sizeHeight * 0.02),
                CustemTextFormField(
                  keyboardType: TextInputType.emailAddress,
                  controller: email,
                  text: "register.email".tr(),
                  prefixIcon: Image.asset(
                    AppAssets.iconEmail,
                    color: Theme.of(context).cardColor,
                  ),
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

                  hintStyleText:
                      Theme.of(context).textTheme.labelLarge as TextStyle,
                  styleText: Theme.of(context).textTheme.labelSmall,
                  borderSideColor: Theme.of(context).canvasColor,
                ),
                SizedBox(height: sizeHeight * 0.02),
                CustemTextFormField(
                  controller: password,
                  text: "register.password".tr(),
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: !showPassword,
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
                CustemTextFormField(
                  controller: rePassword,
                  text: "register.rePassword".tr(),
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: !showRePassword,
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
                      showRePassword = !showRePassword;
                      setState(() {});
                    },
                    icon: Icon(
                      showRePassword ? Icons.visibility : Icons.visibility_off,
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
                    if (password.text != rePassword.text) {
                      return "register.rePasswordNotMatch".tr();
                    }
                    return null;
                  },
                ),
                SizedBox(height: sizeHeight * 0.03),
                CustemElevatedButton(
                  text: "login.create".tr(),

                  onPressed: checkRegister,
                ),
                SizedBox(height: sizeHeight * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "register.already".tr(),
                      style: AppStyle.medium16black.copyWith(
                        color: Theme.of(context).cardColor,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "login.login".tr(),
                        style: AppStyle.boldItalic16primary,
                      ),
                    ),
                  ],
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
    );
  }

  void checkRegister() async {
    if (formKey.currentState!.validate()) {
      //todo 1- showLoading
      DialogUtils.showLoading(context: context, text: "Waiting...");
      try {
        final credential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
              email: email.text,
              password: password.text,
            );
        //todo save user in model user and firebase
        ModelUsers user = ModelUsers(
          id: credential.user?.uid ?? '',
          name: name.text,
          email: email.text,
        );
        await FireBaseOnlineUtils.addUserToFireStore(user);
        //todo save provider
        var userProvider = Provider.of<UserProvider>(context, listen: false);
        userProvider.changeUser(user);
        //todo 2- hedLoading
        DialogUtils.hedLoading(context: context);
        //todo 3- shoeMassage
        DialogUtils.shoeMassage(
          context: context,
          massage: "Register Successfully.",
          title: "Success",
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoute.homeRoute,
                  (route) => false,
                );
              },
              child: Text("OK", style: AppStyle.medium16primary),
            ),
          ],
        );
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          //todo 2- hedLoading
          DialogUtils.hedLoading(context: context);
          //todo 3- shoeMassage
          DialogUtils.shoeMassage(
            context: context,
            massage: "The password provided is too weak.",
            title: "Error",
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("OK", style: AppStyle.medium16primary),
              ),
            ],
          );
        } else if (e.code == 'email-already-in-use') {
          //todo 2- hedLoading
          DialogUtils.hedLoading(context: context);
          //todo 3- shoeMassage
          DialogUtils.shoeMassage(
            context: context,
            massage: "The account already exists for that email.",
            title: "Error",
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("OK", style: AppStyle.medium16primary),
              ),
            ],
          );
        }
      } catch (e) {
        //todo 2- hedLoading
        DialogUtils.hedLoading(context: context);
        //todo 3- shoeMassage
        DialogUtils.shoeMassage(
          context: context,
          massage: e.toString(),
          title: "Error",
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("OK", style: AppStyle.medium16primary),
            ),
          ],
        );
      }
    }
  }
}
