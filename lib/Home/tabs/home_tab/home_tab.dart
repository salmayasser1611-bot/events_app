import 'package:cloud_firestore/cloud_firestore.dart' show QuerySnapshot;
import 'package:events_app/Home/tabs/home_tab/widgets/event_item.dart';
import 'package:events_app/Home/tabs/home_tab/widgets/tab_item_widget.dart';
import 'package:events_app/generated/l10n.dart';
import 'package:events_app/providers/event_list_provider.dart';
import 'package:events_app/providers/language_provider.dart';
import 'package:events_app/providers/theme_provider.dart';
import 'package:events_app/utils/app_colors.dart';
import 'package:events_app/utils/app_styles.dart';
import 'package:events_app/utils/firebase_utils.dart';
import 'package:events_app/utils/size_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../models/event.dart';
import '../../../providers/user_provider.dart';

class HomeTab extends StatefulWidget {
  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  int selectedIndex=0;
  late EventListProvider eventListProvider;
  late UserProvider userProvider;
  @override void initState() {
    WidgetsBinding.instance.addPostFrameCallback(
          (timeStamp) => eventListProvider.
          getAllEventFromFireStore(userProvider.currentUser!.ID),);

  }

  @override
  Widget build(BuildContext context) {
    var width=context.width;
    var height=context.height;
    var themeProvide=Provider.of<ThemeProvider>(context);
    var languageProvider=Provider.of<LanguageProvider>(context);
    eventListProvider=Provider.of<EventListProvider>(context);
    eventListProvider.getEventNameList(context);
    userProvider=Provider.of<UserProvider>(context);
    return SafeArea(
      child: Padding(
        padding:  EdgeInsets.symmetric(
          vertical: height*0.01,
          horizontal: width*0.02
        ),
        child:
            DefaultTabController(
                length: eventListProvider.eventNameList.length,
                child: Column(
                  spacing: height*0.02,
                  children: [
                    Row(
                      spacing: width*0.02,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(S.of(context).welcomeBack,
                              style: Theme.of(context).textTheme.bodyLarge,),
                            Text(userProvider.currentUser?.name??"",
                              style: Theme.of(context).textTheme.titleMedium,)
                          ],
                        ),
                        Spacer(),
                        Icon(themeProvide.isDark()?
                        Icons.dark_mode_outlined:
                        Icons.light_mode_outlined,
                            color: AppColors.strokeDarkColor
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: width*0.02,
                              vertical: height*0.01
                          ),
                          decoration: BoxDecoration(
                              color: AppColors.strokeDarkColor
                          ),
                          child: Text(
                            languageProvider.
                            appLanguage.
                            toUpperCase(),
                            style: AppStyles.regular14WhiteDark,),
                        )
                      ],
                    ),
                    TabBar(
                      dividerColor: Colors.transparent,
                      isScrollable: true,
                       indicatorColor: Colors.transparent,
                        tabAlignment: TabAlignment.start,
                        padding: EdgeInsets.symmetric(
                          horizontal: width*0.01
                        ),
                        onTap: (index) {
                          eventListProvider.changeSelectedIndex(index,
                              userProvider.currentUser!.ID);
                          setState(() {});
                        },
                        tabs:
                        eventListProvider.eventNameList.map((eventName) {
                          return TabItemWidget(
                              selectedBorderColor: Colors.transparent,
                              selectedColor: Theme.of(context).dividerColor,
                              unselectedBorderColor: Theme.of(context).dividerColor,
                              unselectedColor: Colors.transparent,
                              isSelected: eventListProvider.selectedIndex==eventListProvider.eventNameList.indexOf(eventName),
                              eventName: eventName,
                              selectedTextStyle: AppStyles.medium16White,
                              unselectedTextStyle:Theme.of(context).textTheme.headlineMedium);
                        },).toList()
                    ),
            Expanded(
                child: eventListProvider.filterList.isEmpty?
                    Text(S.of(context).noEventsFound,
                    style: Theme.of(context).textTheme.headlineLarge,):
                ListView.separated(
                itemBuilder: (context,index)=>
                    EventItem(
                      event: eventListProvider.filterList[index],
                    ),
                separatorBuilder: (context,index)=>SizedBox(height: height*0.01,),
                itemCount: eventListProvider.filterList.length
                ))
                ])))
    );
  }

}
