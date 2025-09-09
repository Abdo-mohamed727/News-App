import 'package:flutter/material.dart';
import 'package:new_app/core/utils/theme/App_Colors.dart';

class TopHeadlinesTitels extends StatelessWidget {
  final String title;
  final VoidCallback ontap;
  const TopHeadlinesTitels({
    super.key,
    required this.title,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge!.copyWith(
          fontWeight: FontWeight.bold
        )),

        TextButton(
          onPressed: ontap,
          child: Text(
            'View all',
            style: Theme.of(
              context,
            ).textTheme.titleSmall!.copyWith(color: AppColors.primary,fontWeight: FontWeight.w500,),
          ),
        ),
      ],
    );
  }
}
