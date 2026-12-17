
import 'package:events_app/models/event.dart';
import 'package:events_app/providers/event_list_provider.dart';
import 'package:events_app/providers/user_provider.dart';
import 'package:events_app/utils/app_images.dart';
import 'package:events_app/utils/app_theme.dart';
import 'package:events_app/utils/size_config.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class EventItem extends StatelessWidget {
  final Event event;
  const EventItem({required this.event});
  @override
  Widget build(BuildContext context) {
    var height=context.height;
    var width=context.width;
    var eventListProvider=Provider.of<EventListProvider>(context);
    var userProvider=Provider.of<UserProvider>(context);
    return Container(
      height: height*0.2,
      padding: EdgeInsets.symmetric(
        horizontal: width*0.02,
        vertical: height*0.01
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          fit: BoxFit.fill,
            image: AssetImage(
                event.eventImage,
            ))
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: width*0.02,),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Theme.of(context).dividerColor,
                width: 2
              )
            ),
            child: Text("${event.eventDate.day}"
                " ${event.eventDate.month}",
            style: Theme.of(context).textTheme.bodyMedium,),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Theme.of(context).dividerColor)),
            child: Row(
              children: [
                Expanded(
                  child: Text(event.tittle,
                  style: Theme.of(context).textTheme.bodyMedium,),
                ),
                IconButton(
                    onPressed: (){
                     eventListProvider.updateIsFavorite(event,userProvider.currentUser!.ID);
                    },
                    icon: Icon(
                      event.isFavorite?
                          Icons.favorite:
                      Icons.favorite_border_outlined,
                      color: Theme.of(context).dividerColor,//card
                    ))
              ],
            ),
          )
        ],
      ),
    );
  }
}
