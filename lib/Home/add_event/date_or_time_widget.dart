import 'package:events_app/utils/size_config.dart';
import 'package:flutter/material.dart';

class DateOrTimeWidget extends StatelessWidget {
  final Widget dateOrTimeIcon;
  final String eventDateOrtime;
  VoidCallback onChooseDateOrTime;
  final String chooseDateOrTime;
  DateOrTimeWidget(
  {required this.dateOrTimeIcon,
  required this.eventDateOrtime,
  required this.onChooseDateOrTime,
  required this.chooseDateOrTime}
      );

  @override
  Widget build(BuildContext context) {
    var width=context.width;
    var height=context.height;
    return Row(
      spacing: width*0.04,
      children: [
        dateOrTimeIcon,
        Text(eventDateOrtime,
        style: Theme.of(context).textTheme.headlineMedium,),
        TextButton(onPressed: onChooseDateOrTime,
            child: Text(
              chooseDateOrTime,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                decoration: TextDecoration.underline,
                decorationColor: Theme.of(context).dividerColor//card
              ),
            ))
      ],
    );
  }
}
