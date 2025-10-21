import 'package:easy_localization/easy_localization.dart';
import 'package:event_planning_app/UI/home_screen/widgets/custem_text_form_field.dart';
import 'package:event_planning_app/fire_base/fire_base_online_utils.dart';
import 'package:event_planning_app/model/model_users.dart';
import 'package:event_planning_app/provider/app_provider_language.dart';
import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_route.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:event_planning_app/utils/dialog_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

import '../../../provider/event_list_provider.dart';
import '../../../provider/user_provider.dart';
import '../../home_screen/widgets/custem_Elevated_Button.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool showPassword = false;
  bool checkLanguage = false;
  final formKey = GlobalKey<FormState>();
  TextEditingController email = TextEditingController(
    text: "abdullah@gmail.com",
  );
  TextEditingController password = TextEditingController(text: "12345678*A#");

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
                    controller: email,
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
                    controller: password,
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
                    onPressed: checkLogin,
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
                    onPressed: loginGoogle,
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

  void checkLogin() async {
    if (formKey.currentState!.validate()) {
      //todo 1- showLoading
      DialogUtils.showLoading(context: context, text: "Loading...");
      try {
        final credential = await FirebaseAuth.instance
            .signInWithEmailAndPassword(
              email: email.text,
              password: password.text,
            );
        //todo read user in firebase fireStore
        var user = await FireBaseOnlineUtils.readUserFromFireBase(
          credential.user?.uid ?? '',
        );
        if (user == null) {
          return;
        }
        //todo save in provider
        var userProvider = Provider.of<UserProvider>(context, listen: false);
        userProvider.changeUser(user);
        var eventProvider = Provider.of<EventListProvider>(
          context,
          listen: false,
        );
        eventProvider.changeSelectIndex(0, userProvider.user!.id);
        //todo 2- hedLoading
        DialogUtils.hedLoading(context: context);
        //todo 3- shoeMassage
        DialogUtils.shoeMassage(
          context: context,
          massage: "Login Successfully.",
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
        if (e.code == 'invalid-credential') {
          //todo 2- hedLoading
          DialogUtils.hedLoading(context: context);
          //todo 3- shoeMassage
          DialogUtils.shoeMassage(
            context: context,
            massage:
                "The supplied auth credential is incorrect, malformed or has expired.",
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

  Future<void> loginGoogle() async {
    DialogUtils.showLoading(context: context, text: "Loading...");
    try {
      // Trigger the authentication flow
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        //todo 2- hedLoading
        DialogUtils.hedLoading(context: context);
        //todo 3- shoeMassage
        DialogUtils.shoeMassage(
          context: context,
          massage: "You have cancelled the Google sign-in process.",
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
        return;
      }

      // Obtain the auth details from the request
      final GoogleSignInAuthentication? googleAuth =
          await googleUser?.authentication;

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );

      // Once signed in, return the UserCredential
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);
      //todo save in provider
      var userProvider = Provider.of<UserProvider>(context, listen: false);
      userProvider.changeUser(userCredential.user as ModelUsers);
      //todo 2- hedLoading
      DialogUtils.hedLoading(context: context);
      //todo 3- shoeMassage
      DialogUtils.shoeMassage(
        context: context,
        massage: "Login Successfully.",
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
