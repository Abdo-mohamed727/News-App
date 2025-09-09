import 'package:flutter/material.dart';
import 'package:new_app/core/utils/theme/App_Colors.dart';

class AppBarbutton extends StatelessWidget {
  final IconData icon;
  final VoidCallback ontap;
  final double size;
  const AppBarbutton({
    super.key,
    required this.ontap,
    required this.icon,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Padding(
        padding: const EdgeInsets.only(right: 12.0),
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.grey2,
          ),
          child: Icon(icon, size: size),
        ),
      ),
    );
  }
}
