import 'package:event_planning_app/UI/home_screen/widgets/custem_text_form_field.dart';
import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_style.dart';
import 'package:flutter/material.dart';

import '../home/widget/item_List_even.dart';

class LoveTap extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var sizeHeight = MediaQuery.of(context).size.height;
    var sizeWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(
          vertical: sizeHeight * 0.02,
          horizontal: sizeWidth * 0.04,
        ),
        child: Column(
          children: [
            CustemTextFormField(
              borderSideColor: AppColors.primaryLight,
              text: "Search for Event",
              hintStyleText: AppStyle.bold14primary,
              prefixIcon: Image.asset(AppAssets.search),
            ),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsetsGeometry.symmetric(
                  vertical: sizeHeight * 0.02,
                  horizontal: sizeWidth * 0.01,
                ),
                itemBuilder: (context, index) => ItemListEven(),
                separatorBuilder: (context, index) =>
                    SizedBox(height: sizeHeight * 0.02),
                itemCount: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
