import 'package:events_app/auth/register/register_navigator.dart';
import 'package:events_app/auth/register/register_view_model.dart';
import 'package:events_app/models/my_user.dart';
import 'package:events_app/providers/theme_provider.dart';
import 'package:events_app/utils/app_routes.dart';
import 'package:events_app/utils/dialog_utils.dart';
import 'package:events_app/utils/firebase_utils.dart';
import 'package:events_app/utils/size_config.dart';
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuthException, FirebaseAuth;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../generated/l10n.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_images.dart';
import '../log_in/widgets/custom_elevated_button.dart';
import '../log_in/widgets/custom_text_field.dart';
class RegisterScreen extends StatefulWidget {
 RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>implements RegisterNavigator {
var formKey=GlobalKey<FormState>();

 var nameController=TextEditingController();

 var emailController=TextEditingController();

 var passwordController=TextEditingController();

 var confirmPassword=TextEditingController();
RegisterViewModel viewModel=RegisterViewModel();
@override void initState() {
    viewModel.registerNavigator=this;}
  @override
  Widget build(BuildContext context) {
    var themeProvider=Provider.of<ThemeProvider>(context);
    var height=context.height;
    var width =context.width;
    return  ChangeNotifierProvider(
      create: (context) => viewModel,
      child: Scaffold(
        body: SingleChildScrollView(
          child: SafeArea(
              child:
              Padding(
                padding:  EdgeInsets.symmetric(
                    vertical: height*0.02,
                    horizontal: width*0.04
                ),
                child: Column(
                  children: [
                    Image.asset(
                        themeProvider.appTheme==ThemeMode.dark?
                        AppImages.logoDark:
                        AppImages.logo
                    ),
                    Text(S.of(context).createAccount,
                      style: Theme.of(context).textTheme.headlineSmall,),
                    CustomTextField(
                      hintText: S.of(context).enterYourName,
                      prefixIcon: Icon(Icons.person,
                        color: AppColors.greyColor,),
                    controller: nameController,
                    validator: (text) {
                      if(text==null||text.trim().isEmpty)
                        return "please enter name";
                      else return null;
                    },),
                    CustomTextField(
                      hintText: S.of(context).enterYourEmail,
                      prefixIcon: Icon(Icons.email_outlined,
                        color: AppColors.greyColor,),
                    controller: emailController,
                    validator: (text) {
                      final bool emailValid =
                      RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                          .hasMatch(text!);
                      if(emailValid)
                        return null;
                      else if(text==null||text.trim().isEmpty)
                        return"please Enter Valid Email";
                    },),
                    CustomTextField(hintText: S.of(context).enterYourPassword,
                        isPasssword: true,
                        prefixIcon: Icon(Icons.lock_open_outlined,
                          color: AppColors.greyColor,),
                        suffixIcon: Icon(Icons.visibility,
                          color: AppColors.greyColor,),
                    controller: passwordController,
                    validator: (text) {
                      if(text==null||text.trim().isEmpty||text.length<6)
                        return "invalid Password";
                    },),
                    CustomTextField(hintText: S.of(context).enterRePassword,
                        isPasssword: true,
                        prefixIcon: Icon(Icons.lock_open_outlined,
                          color: AppColors.greyColor,),
                        suffixIcon: Icon(Icons.visibility,
                          color: AppColors.greyColor,),
                      controller: confirmPassword,
                      validator: (text) {
                        if(text==null||text.trim().isEmpty||text.length<6)
                          return "invalid Password";
                      },),
                     SizedBox(
                       height: height*0.01,
                     ),
                    CustomElevatedButton(
                        child: Text(S.of(context).signUp),
                        onPressed:(){
                          register();
                        },
                        backgroundColor: Theme.of(context).dividerColor),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(S.of(context).alreadHaveAnAcc,
                          style: Theme.of(context).textTheme.bodyLarge,),
                        TextButton(
                          onPressed: (){
                            Navigator.pushReplacementNamed(context,
                                AppRoutes.logInScreen);
                          },
                          child: Text(S.of(context).createAccount,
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
                            Text(S.of(context).signUpWithGoogle,
                              style: Theme.of(context).textTheme.labelSmall,)
                          ],
                        ))


                  ],
                ),
              )
          ),
        ),
      ),
    );
  }

  void register()async{
    if (formKey.currentState?.validate()==true)
    { DialogUtils.showLoading(context: context);
      try {
        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );
        MyUser myUser=MyUser(
            ID:credential.user?.uid??"" ,
            name: nameController.text,
            email: emailController.text);
        await FirebaseUtils.addUserToFireStore(myUser);
        Navigator.pop(context);
        DialogUtils.showMessage(context: context,
          message: "Register successfully",
          tittle: "Success",
          positiveActionName: "OK",
          positiveAction: (){
          Navigator.pushReplacementNamed(context, AppRoutes.homeScreenRoute);
          }
        );
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          Navigator.pop(context);
          DialogUtils.showMessage(context: context,
              message: "Password Provided is too Weak",
              tittle: "Weak Password",
              positiveActionName: "OK",
          );
        } else if (e.code == 'email-already-in-use') {
          Navigator.pop(context);
          DialogUtils.showMessage(context: context,
              message: "Email already exists",
              tittle: "Error",
              positiveActionName: "OK",
          );
        }
      } catch (e) {
        Navigator.pop(context);
        DialogUtils.showMessage(context: context,
          message: e.toString(),
          tittle: "Error",
          positiveActionName: "OK",
        );
      }
    }
  }

  @override
  void hideMyloading() {
   Navigator.pop(context);
  }

  @override
  void showMyLoading(String loadingMessage) {
    DialogUtils.showLoading(context: context);
  }

  @override
  void showMyMessage(String message) {
DialogUtils.showMessage(context: context, message: message);
  }
}
