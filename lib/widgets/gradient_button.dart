import 'package:flutter/material.dart';
import 'package:singnup_login_ui/themes/App_color.dart';

class GradientButton extends StatelessWidget {
  const GradientButton({
    super.key,
    required this.label,
    required this.onpressed,
  });
  final String label;

  final VoidCallback? onpressed;

  @override
  Widget build(BuildContext context) {
    return Container( 
      height: 56,
      decoration: BoxDecoration(
        gradient: AppColor.PrimaryGradient,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onpressed,
          borderRadius: BorderRadius.circular(24),
          child: Center(
            child: Text(
              label,
              style: const TextStyle(
                color: AppColor.textWhite,
                fontSize: 16,
                fontWeight: FontWeight(200),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
