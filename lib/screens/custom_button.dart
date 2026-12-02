import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portento_mobprog/widgets/custom_text.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'elevated',
    required this.buttonName,
    this.fontColor = Colors.black,
    this.backgroundColor,
    this.outlineColor = Colors.grey,
    required this.onPressed,
  });

  final String buttonType, buttonName;
  final Color fontColor, outlineColor;
  final Color? backgroundColor;
  final VoidCallback onPressed;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    final type = widget.buttonType.toLowerCase();

    if (type == 'outlined') {
      return OutlinedButton(
        onPressed: widget.onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: widget.backgroundColor ?? Colors.white,
          padding: EdgeInsets.symmetric(
            vertical: ScreenUtil().setHeight(10),
            horizontal: ScreenUtil().setWidth(24),
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          side: BorderSide(color: widget.outlineColor),
        ),
        child: CustomText(
          text: widget.buttonName,
          fontSize: ScreenUtil().setSp(13),
          color: widget.fontColor,
          fontWeight: FontWeight.w600,
        ),
      );
    }

    return ElevatedButton(
      onPressed: widget.onPressed,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: widget.backgroundColor ?? const Color(0xFFEDE7F6),
        padding: EdgeInsets.symmetric(
          vertical: ScreenUtil().setHeight(10),
          horizontal: ScreenUtil().setWidth(24),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: CustomText(
        text: widget.buttonName,
        fontSize: ScreenUtil().setSp(13),
        color: widget.fontColor,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
