import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:chips_choice/chips_choice.dart';
import '../controllers/news_controller.dart';

class CategoryChips extends StatelessWidget {
  final NewsController controller = Get.find<NewsController>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      child: Obx(
        () => ChipsChoice<int>.single(
          value: controller.selectedIndex.value,
          onChanged: (val) {
            controller.selectedIndex.value = val;
            controller.fetchNewsByCategory(controller.categories[val].name);
          },
          choiceItems: C2Choice.listFrom<int, dynamic>(
            source: controller.categories,
            value: (i, v) => i,
            label: (i, v) => v.displayName,
          ),
          choiceStyle: C2ChipStyle.filled(
            borderRadius: const BorderRadius.all(Radius.circular(25)),
            color: Theme.of(context).chipTheme.backgroundColor,
            foregroundColor: Theme.of(context).chipTheme.labelStyle?.color,
            selectedStyle: C2ChipStyle(
              backgroundColor: Theme.of(context).chipTheme.selectedColor!,
              foregroundColor: Theme.of(
                context,
              ).chipTheme.secondaryLabelStyle?.color,
            ),
          ),
        ),
      ),
    );
  }
}
