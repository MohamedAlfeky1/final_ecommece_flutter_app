import 'package:flutter/material.dart';

import '../core/resources/app_colors.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.CategoryName});
  final String CategoryName;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 17),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColor.greyColor300,
      ),
      child: Text(CategoryName, style: TextStyle(fontWeight: FontWeight.w400)),
    );
  }
}
