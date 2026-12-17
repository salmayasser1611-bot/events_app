import 'package:events_app/utils/size_config.dart';
import 'package:flutter/material.dart';

class TabItemWidget extends StatelessWidget {
 final bool isSelected;
  final Color selectedColor;
  final Color unselectedColor;
  final Color selectedBorderColor;
  final Color unselectedBorderColor;
  final String eventName;
  final TextStyle? selectedTextStyle;
  final TextStyle? unselectedTextStyle;
  TabItemWidget({
    required this.selectedBorderColor,
    required this.selectedColor,
    required this.unselectedBorderColor,
    required this.unselectedColor,
    required this.isSelected,
    required this.eventName,
    required this.selectedTextStyle,
    required this.unselectedTextStyle
}

      );

  @override
  Widget build(BuildContext context) {
    var width=context.width;
    var height=context.height;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: isSelected?selectedColor:unselectedColor,
        border: Border.all(
          color: isSelected?selectedBorderColor:unselectedBorderColor,
          width: 2
        )
      ),
      child: Text(eventName,
      style: isSelected?
      selectedTextStyle:
      unselectedTextStyle,),
    );
  }
}
