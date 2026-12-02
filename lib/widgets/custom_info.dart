import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portento_mobprog/constants.dart';
import 'package:portento_mobprog/widgets/custom_text.dart';

class NotificationWidget extends StatelessWidget {
 const NotificationWidget({
   super.key,
   required this.name,
   required this.post,
   required this.description,
 });
 final String name;
 final String post;
 final String description;
 @override
 Widget build(BuildContext context) {
   return Container(
     padding: EdgeInsets.all(ScreenUtil().setSp(15)),
     decoration: const BoxDecoration(
       border: Border(
         bottom: BorderSide(color: Color(0xFFE0E0E0)),
       ),
     ),
     child: Row(
       children: [
         CircleAvatar(
           backgroundColor: fbLightPrimary,
           child: const Icon(
             Icons.person,
             color: fbDarkPrimary,
           ),
         ),
         SizedBox(width: ScreenUtil().setSp(10)),
         Expanded(
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               CustomText(
                 text: name,
                 fontSize: ScreenUtil().setSp(17),
                 color: Colors.black,
                 fontWeight: FontWeight.w800,
               ),
               CustomText(
                 text: 'Posted: $post',
                 fontSize: ScreenUtil().setSp(12),
                 color: Colors.black,
               ),
               CustomText(
                 text: description,
                 fontSize: ScreenUtil().setSp(11),
                 color: Colors.grey,
                 fontStyle: FontStyle.italic,
               ),
             ],
           ),
         ),
         const Icon(Icons.more_horiz),
       ],
     ),
   );
 }
}