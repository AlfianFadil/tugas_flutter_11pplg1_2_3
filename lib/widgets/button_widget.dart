import 'package:flutter/material.dart';
import 'package:flutter_project_2_3/widgets/color.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? backgroundcolor;
  final Color? textcolor;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.backgroundcolor,
    this.textcolor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundcolor ?? AppColor.primaryblue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 4,
          shadowColor: AppColor.neutralgraymedium,
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
            color: textcolor ?? AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
