import 'package:events_app/Home/tabs/profile_tab/language_bottom_sheet.dart';
import 'package:events_app/generated/l10n.dart';
import 'package:events_app/providers/event_list_provider.dart';
import 'package:events_app/providers/theme_provider.dart';
import 'package:events_app/providers/user_provider.dart';
import 'package:events_app/utils/app_colors.dart';
import 'package:events_app/utils/app_images.dart';
import 'package:events_app/utils/app_routes.dart';
import 'package:events_app/utils/size_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../utils/app_styles.dart';

class ProfileScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    var width =context.width;
    var height=context.height;
    var themeProvider=Provider.of<ThemeProvider>(context);
    var userProvider=Provider.of<UserProvider>(context);
    var eventListProvider=Provider.of<EventListProvider>(context);
    return Padding(
      padding:  EdgeInsets.symmetric(
          horizontal: width*0.02,
          vertical: height*0.08
      ),
      child: Column(
        spacing: height*0.02,
        crossAxisAlignment: .stretch,
        children: [
          CircleAvatar(
            backgroundImage: AssetImage(AppImages.profileImage),
            radius: 100,
          ),
          Text(userProvider.currentUser!.name,
            style:Theme.of(context).textTheme.headlineLarge,
          ),
          Text(userProvider.currentUser!.email,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          _buildProfileTabItem(
              isDark: themeProvider.isDark(),
              title: S.of(context).dark,
              child: Switch(
                  activeThumbColor:Colors.white ,
                 activeTrackColor:AppColors.mainDarkColor ,
                  inactiveThumbColor:Colors.white ,
                  inactiveTrackColor: AppColors.lightGreyColor,
                  trackOutlineColor: WidgetStateProperty.resolveWith
                  <Color?>((Set<WidgetState> states) {
          if (states.contains(WidgetState.selected)) {
       return Colors.transparent.withValues(alpha: .48);
         }
         return AppColors.lightGreyColor; // Use the default color.
         }),
                  value:themeProvider.isDark() ,
                  onChanged: (value){
                themeProvider.changeTheme(value?
                themeProvider.appTheme=ThemeMode.dark:
                themeProvider.appTheme=ThemeMode.light);
                  }),
              context: context),
          _buildProfileTabItem(
              isDark: themeProvider.isDark(),
              title: S.of(context).language,
              child: IconButton(
                  onPressed: ()=>
                      showLanguageBottomSheet(context)
                  ,
                  icon: Icon(Icons.arrow_forward_ios,
                  color: AppColors.mainLightColor,)),
              context: context),
          _buildProfileTabItem(
              isDark: themeProvider.isDark(),
              title: S.of(context).logOut,
              child: IconButton(
                  onPressed: (){
                    Navigator.pushNamedAndRemoveUntil(context,
                      AppRoutes.logInScreen,
                        (route) =>false );
                    context.read<EventListProvider>().
                    changeSelectedIndex(0, userProvider.currentUser!.ID);
                  },
                  icon: Icon(Icons.login_outlined,
                    color: AppColors.redColor,)),
              context: context),
          


        ],
      ),
    );

  }
  Widget _buildProfileTabItem({
    required bool isDark,
    required String title,
    required Widget child,
    required BuildContext context
  }){
    return Container(
      decoration: BoxDecoration(
          color: isDark?Colors.transparent:Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              width: 2,
              color: isDark?AppColors.strokeDarkColor:
              AppColors.strokeWhiteColor
          )
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(
          horizontal: context.width*0.02,
              vertical: context.height*0.01
        ),
        title: Text(title,
        style: Theme.of(context).textTheme.headlineMedium,),
        trailing: Icon(Icons.import_contacts_rounded),
      ),
    );
  }
  void showLanguageBottomSheet(BuildContext context)
  {
    showModalBottomSheet(context: context,
        builder: (context)=>LanguageBottomSheet()
    );
  }
}