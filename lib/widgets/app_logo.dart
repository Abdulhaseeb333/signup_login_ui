import 'package:flutter/material.dart';
import 'package:singnup_login_ui/themes/App_color.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.height = 58});
  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/ohs-logo.avif',
      height: height,
      filterQuality: FilterQuality.high,
      errorBuilder: (context, error, stackTrace) =>
          _FallbackWordmark(height: height),
    );
  }
}

class _FallbackWordmark extends StatelessWidget {
  const _FallbackWordmark({required this.height});
  final double height;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.bolt, color: AppColor.textWhite, size: height),
        const SizedBox(width: 6),
        Text(
          'OHS',
          style: TextStyle(
            color: AppColor.textWhite,
            fontSize: height * 0.9,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}
