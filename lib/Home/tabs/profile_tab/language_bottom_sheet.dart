import 'package:events_app/generated/l10n.dart';
import 'package:events_app/providers/language_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LanguageBottomSheet extends StatefulWidget {
  const LanguageBottomSheet({super.key});

  @override
  State<LanguageBottomSheet> createState() => _LanguageBottomSheetState();
}

class _LanguageBottomSheetState extends State<LanguageBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var languageProvider=Provider.of<LanguageProvider>(context);
    return Padding(
      padding:  EdgeInsets.symmetric(
          horizontal:16 ,
     vertical: 8 ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: (){
              languageProvider.changeLanguage("en");
            },
            child: languageProvider.appLanguage=="en"?
                getSelectedLanguageWidget("english"):
                getUnSelectedLanguageWidget("العربية")
          ),
          InkWell(
            onTap: (){
              languageProvider.changeLanguage("ar");
            },
            child: languageProvider.appLanguage=='ar'?
                getSelectedLanguageWidget("العربية"):
                getUnSelectedLanguageWidget("English")
          )

        ],
      ),
    );
  }

  Widget getSelectedLanguageWidget(String language){
    return Row(
      children: [
        Text(language,
          style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 24,
              color: Colors.black
          ),),
        Icon(Icons.check,
          size: 35,
          color: Colors.teal,
        )
      ],
    );

  }
  Widget getUnSelectedLanguageWidget(String language){
    return Row(
      children: [
        Text(language,
          style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 24,
              color: Colors.black
          ),),
      ],
    );


  }

}
