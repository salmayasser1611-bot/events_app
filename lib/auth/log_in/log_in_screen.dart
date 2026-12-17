import 'package:events_app/auth/log_in/login_navigator.dart';
import 'package:events_app/auth/log_in/login_view_model.dart';
import 'package:events_app/auth/log_in/widgets/custom_elevated_button.dart';
import 'package:events_app/auth/log_in/widgets/custom_text_field.dart';
import 'package:events_app/generated/l10n.dart';
import 'package:events_app/providers/theme_provider.dart';
import 'package:events_app/utils/app_colors.dart';
import 'package:events_app/utils/app_images.dart';
import 'package:events_app/utils/app_routes.dart';
import 'package:events_app/utils/dialog_utils.dart';
import 'package:events_app/utils/size_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class LogInScreen extends StatefulWidget {
  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen>implements LoginNavigator {
  var formKey=GlobalKey<FormState>();
  var emailController=TextEditingController();
  var passwordController=TextEditingController();
  LoginViewModel loginViewModel=LoginViewModel();
  @override void initState() {
    loginViewModel.loginNavigator=this;
  }
  @override
  Widget build(BuildContext context) {
    var width=context.width;
    var height=context.height;
    var themeProvider=Provider.of<ThemeProvider>(context);
    return
      ChangeNotifierProvider(
        create: (context) => loginViewModel,
        child: Scaffold(
          body: SingleChildScrollView(
            child: SafeArea(
                child:
                Padding(
                  padding:  EdgeInsets.symmetric(
                    vertical: height*0.02,
                    horizontal: width*0.04
                  ),
                  child: Form(
                    key: formKey,
                    child: Column(
                      children: [
                        Image.asset(
                            themeProvider.appTheme==ThemeMode.dark?
                                AppImages.logoDark:
                                AppImages.logo
                        ),
                        Text(S.of(context).logInToYourAcc,
                        style: Theme.of(context).textTheme.headlineSmall,),
                        CustomTextField(
                          hintText: S.of(context).enterYourEmail,
                        prefixIcon: Icon(Icons.email_outlined,
                        color: AppColors.greyColor,),
                          controller: emailController,
                          validator: (text){
                            final bool emailValid =
                            RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                .hasMatch(text!);
                            if(text.trim().isEmpty||text==null)
                              return "please Enter Email";
                            if (emailValid)
                              return null;
                          },
                          keyboardType: TextInputType.emailAddress,
                        ),
                        CustomTextField(
                          hintText: S.of(context).enterYourPassword,
                        isPasssword: true,
                        prefixIcon: Icon(Icons.lock_open_outlined,
                          color: AppColors.greyColor,),
                        suffixIcon: Icon(Icons.visibility,
                          color: AppColors.greyColor,),
                          controller: passwordController,
                          validator:(text) {
                            if(text==null||text.trim().isEmpty)
                              return "please Enter Password";
                            if(text.length>6)
                             return null;
                          },
                          keyboardType: TextInputType.number,
                        ),
                        Row(
                          mainAxisAlignment:MainAxisAlignment.end ,
                          children: [
                            TextButton(onPressed: (){},
                                child: Text(
                                  style: Theme.of(context).
                                  textTheme.
                                  labelLarge?.copyWith(
                                    decoration: TextDecoration.underline
                                  ),
                                    S.of(context).forgetPassword)),
                          ],
                        ),
                        CustomElevatedButton(
                            child: Text(S.of(context).logIn),
                            onPressed:(){
                             login;
                            },
                            backgroundColor: Theme.of(context).dividerColor),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("don't have an Account",
                            style: Theme.of(context).textTheme.bodyLarge,),
                            TextButton(
                              onPressed: (){
                                Navigator.pushReplacementNamed(context,
                                    AppRoutes.registerScreen);
                              },
                                child: Text(S.of(context).signUp,
                                style: Theme.of(context).
                                textTheme.
                                labelLarge?.
                                copyWith(
                                  decoration: TextDecoration.underline,
                                  color: Theme.of(context).dividerColor
                                )
                                ,),
                            )
                          ],
                        ),
                        Row(
                          children: [
                          Expanded(child: Divider(
                            color: Theme.of(context).dividerColor,
                            thickness: 2,
                            indent: width*0.06,
                            endIndent: width*0.06,
                          )),
                            Text("or",
                            style: Theme.of(context).textTheme.labelMedium,),
                            Expanded(child: Divider(
                              color: Theme.of(context).dividerColor,
                              thickness: 2,
                              indent: width*0.06,
                              endIndent: width*0.06,
                            ))
                        ],),
                        CustomElevatedButton(
                          backgroundColor: Colors.transparent,
                          borderSide: Theme.of(context).dividerColor,
                          onPressed: (){},
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(AppImages.googleIcon),
                                Text(S.of(context).logInWithGoogle,
                                style: Theme.of(context).textTheme.labelSmall,)
                              ],
                            ))


                      ],
                    ),

                  ),
                )
            ),
          ),
        ),
      );
  }
  void login()async{
    if(formKey.currentState!.validate())
      {
        loginViewModel.login(emailController.text, passwordController.text);
      };
  }

  @override
  void hideLoading() {
   Navigator.pop(context);
  }

  @override
  void showMyLoading() {
   DialogUtils.showLoading(context: context);
  }

  @override
  void showMyMessage(String message) {
   DialogUtils.showMessage(context: context,
     message: message,
     positiveActionName: "ok"
   );
  }
}
