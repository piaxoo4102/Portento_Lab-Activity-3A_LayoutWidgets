import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portento_mobprog/widgets/custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'outlined',
    required this.buttonName,
    this.fontColor = Colors.black,
    this.outlineColor = Colors.black,
    required this.onPressed,
  });

  final String buttonType, buttonName;
  final Color fontColor, outlineColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final normalizedButtonType = buttonType.trim().toLowerCase();
    if (normalizedButtonType == 'outlined') {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            vertical: ScreenUtil().setHeight(6),
            horizontal: ScreenUtil().setWidth(20),
          ), // EdgeInsets.symmetric
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ), // RoundedRectangleBorder
          side: BorderSide(color: outlineColor),
        ),
        child: CustomText(
          text: buttonName,
          fontSize: ScreenUtil().setSp(12),
          color: fontColor,
        ), // CustomText
      ); // OutlinedButton
    } else {
      return ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: const Color(0xFFEDE7F6),
          padding: EdgeInsets.symmetric(
            vertical: ScreenUtil().setHeight(6),
            horizontal: ScreenUtil().setWidth(20),
          ), // EdgeInsets.symmetric
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ), // RoundedRectangleBorder
        ),
        child: CustomText(
          text: buttonName,
          fontSize: ScreenUtil().setSp(12),
          color: fontColor,
        ), // CustomText
      ); // ElevatedButton
    }
  }
}
