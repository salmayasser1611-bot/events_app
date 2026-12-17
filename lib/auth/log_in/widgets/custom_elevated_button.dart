import 'package:events_app/utils/size_config.dart';
import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final VoidCallback onPressed;
 final Widget child;
 final Color backgroundColor;
 final Color? borderSide;
  CustomElevatedButton({
    required this.child,
    required this.onPressed,
    required this.backgroundColor,
    this.borderSide
  });

  @override
  Widget build(BuildContext context) {
    var width=context.width;
    var height =context.height;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(
          vertical: height*0.01,
          horizontal: width*0.02
        ),
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            width: 2,
            color: borderSide??Colors.transparent
          )
        )
      ),
        onPressed: onPressed,
        child: child);
  }
}
