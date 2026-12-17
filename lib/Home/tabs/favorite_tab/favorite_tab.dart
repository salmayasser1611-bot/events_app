import 'package:events_app/auth/log_in/widgets/custom_text_field.dart';
import 'package:events_app/generated/l10n.dart';
import 'package:events_app/providers/event_list_provider.dart';
import 'package:events_app/providers/user_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../utils/size_config.dart';
import '../home_tab/widgets/event_item.dart';

class FavoriteTab extends StatefulWidget {
  const FavoriteTab({super.key});

  @override
  State<FavoriteTab> createState() => _FavoriteTabState();
}

class _FavoriteTabState extends State<FavoriteTab> {
  late EventListProvider eventListProvider;
  late UserProvider userProvider;
  @override void initState() {
    WidgetsBinding.instance.addPostFrameCallback(
          (timeStamp) => eventListProvider.getAllFavoriteEvents(userProvider.currentUser!.ID),
    );super.initState();
  }
  @override
  Widget build(BuildContext context) {
    var width=context.width;
    var height=context.height;
    eventListProvider=Provider.of<EventListProvider>(context);
    userProvider=Provider.of<UserProvider>(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width*0.04,
          vertical: height*0.02
        ),
        child: Column(
          children: [
            CustomTextField(
              suffixIcon: Icon(Icons.search_outlined,
              color: Theme.of(context).dividerColor,),
                hintText:S.of(context).searchEvent ),
            Expanded(
                child: eventListProvider.favoriteList.isEmpty?
                    Text(S.of(context).noEventsFound,
                    style: Theme.of(context).textTheme.headlineLarge,):
                ListView.separated(
                    itemBuilder: (context,index)=>EventItem(
                        event: eventListProvider.favoriteList[index]),
                    separatorBuilder: (context,index)=>SizedBox(height: height*0.01,),
                    itemCount: eventListProvider.favoriteList.length
                ))
          ],
        ),
      ),
    );
  }
}
