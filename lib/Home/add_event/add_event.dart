import 'package:events_app/Home/add_event/date_or_time_widget.dart';
import 'package:events_app/Home/tabs/home_tab/widgets/event_item.dart';
import 'package:events_app/Home/tabs/home_tab/widgets/tab_item_widget.dart';
import 'package:events_app/auth/log_in/widgets/custom_elevated_button.dart';
import 'package:events_app/auth/log_in/widgets/custom_text_field.dart';
import 'package:events_app/generated/l10n.dart';
import 'package:events_app/models/event.dart';
import 'package:events_app/providers/event_list_provider.dart';
import 'package:events_app/providers/theme_provider.dart';
import 'package:events_app/utils/app_images.dart';
import 'package:events_app/utils/app_routes.dart';
import 'package:events_app/utils/app_styles.dart';
import 'package:events_app/utils/firebase_utils.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/user_provider.dart';
import '../../utils/size_config.dart';

class AddEvent extends StatefulWidget {
  AddEvent({super.key});
  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  int selectedIndex=0;
  var selectedEventImage="";//todo :image
  var selectedEventName="";//todo :name
  List<String>imagesLightList=[
    AppImages.sportLight,
    AppImages.birthdayLight,
    AppImages.meetingLight,
    AppImages.exhibtionLight,
    AppImages.bookLight

  ];
  List<String>imagesDarkList=[
    AppImages.sportDark,
    AppImages.birthdayDark,
    AppImages.meetingDark,
    AppImages.exhibtionDark,
    AppImages.bookDark,
  ];
  var tittle="";
  var description="";
  var _formkey=GlobalKey<FormState>();
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
 late EventListProvider eventListProvider;
 late UserProvider userProvider;
  @override
  Widget build(BuildContext context) {
    eventListProvider=Provider.of<EventListProvider>(context);
    List<String>eventNameList=[
      S.of(context).sport,
      S.of(context).birthday,
      S.of(context).meeting,
      S.of(context).exhibtion,
      S.of(context).bookClub,
    ];
    var themeProvider=Provider.of<ThemeProvider>(context);
    var width=context.width;
    var height=context.height;
    selectedEventName=eventNameList[selectedIndex];
    selectedEventImage=themeProvider.isDark()?
    imagesDarkList[selectedIndex]:
    imagesLightList[selectedIndex];
     userProvider=Provider.of<UserProvider>(context);
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: height*0.1,
        leading: Container(
          margin: EdgeInsets.symmetric(
            horizontal: width*0.01,
            vertical: height*0.001
          ),
          decoration:BoxDecoration(
            borderRadius: BorderRadius.circular(8),
          ) ,
          child: IconButton(
              onPressed: (){
                Navigator.pushReplacementNamed(context, AppRoutes.homeScreenRoute);
              },
              icon: Icon(Icons.arrow_back_ios)),
        ),
        title: Text(S.of(context).addEvent,
        style: Theme.of(context).textTheme.titleSmall,),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formkey,
          child: Column(
            spacing: height*0.02,
            children: [
             Container(
               clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    width: 2,
                    color: Theme.of(context).dividerColor
                  )
                ),
                child:
                  Image.asset(
                    selectedEventImage,
                  fit: BoxFit.fill,),
              ),
              SizedBox(
                height: height*0.08,
                child:
                ListView.separated(
                  scrollDirection:Axis.horizontal,
                    itemBuilder: (context, index) =>
                        InkWell(
                          onTap: () {
                            selectedIndex=index;
                            setState(() {});
                          },
                      child: TabItemWidget(
                          selectedBorderColor: Theme.of(context).dividerColor,
                          selectedColor: Theme.of(context).dividerColor,
                          unselectedBorderColor: Theme.of(context).dividerColor,
                          unselectedColor: Colors.transparent,
                          isSelected: selectedIndex==index,
                          eventName: eventNameList[index],
                          selectedTextStyle: AppStyles.medium16White,
                          unselectedTextStyle: Theme.of(context).textTheme.headlineMedium),
                    ),
                    separatorBuilder: (context, index) => SizedBox(),
                    itemCount: eventNameList.length),
              ),
              Text(S.of(context).tittle,
              style: Theme.of(context).textTheme.headlineMedium,),
              CustomTextField(
                  hintText:S.of(context).eventTitle ,
              onChanged: (text)=>tittle=text,
              validator: (text){
                    if(text==null||text.isEmpty)
                      return"please enter tittle";
                    return null;
              },),
              Text(S.of(context).eventDescription,
                style: Theme.of(context).textTheme.headlineMedium,),
              CustomTextField(
                  hintText:S.of(context).eventDescription,
                onChanged: (text)=>description=text,
                maxLines: 6,
                validator: (text) {
                  if(text==null||text.isEmpty)
                    return "enter description";
                  return null;
                },
              ),
              DateOrTimeWidget(
                  dateOrTimeIcon: Icon(Icons.date_range_outlined,
                  color: Theme.of(context).dividerColor,),//card
                  eventDateOrtime: S.of(context).eventDate,
                  onChooseDateOrTime:onChooseDate,
                  chooseDateOrTime: selectedDate==null?
                      S.of(context).chooseDate:
                      "${selectedDate?.month}"
                          " ${selectedDate?.day},"
                          "${selectedDate?.year}"
              ),
              DateOrTimeWidget(
                  dateOrTimeIcon: Icon(Icons.date_range_outlined,
                  color: Theme.of(context).dividerColor,),//card
                  eventDateOrtime: S.of(context).eventTime,
                  onChooseDateOrTime:onChooseTime,
                  chooseDateOrTime: selectedTime==null?
                 S.of(context).chooseTime:
             "${selectedTime}" ),
              CustomElevatedButton(
                  child: Text(S.of(context).addEvent,
                  style: AppStyles.medium16White,),
                  onPressed: addEvent,
                  backgroundColor: Theme.of(context).dividerColor)//card
            ],
          ),
        ),
      ),
    );
  }
  void onChooseDate()async{
    var chooseDate= await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(Duration(days: 365)));
     selectedDate=chooseDate;
     setState(() {});
  }
  void onChooseTime()async{
    var chooseTime= await showTimePicker(
        context: context,
        initialTime:TimeOfDay.now() );
    selectedTime=chooseTime;
    setState(() {});
  }
  void addEvent() async{
    if(_formkey.currentState?.validate()==true)
      { var event =Event(
          tittle: tittle,
          description: description,
          eventTime: selectedTime.toString(),//
          eventName: selectedEventName,
          eventImage: selectedEventImage,
          eventDate: selectedDate!);
       await  FirebaseUtils.addEventToFirestore(event,userProvider.currentUser!.ID).timeout(Duration(),
       onTimeout: (){
         eventListProvider.getAllEventFromFireStore(userProvider.currentUser!.ID);
         Navigator.pushReplacementNamed(context, AppRoutes.homeScreenRoute);
       });

      }
  }
}
