import 'package:flutter/material.dart';
import 'package:flutter_application_1_figma/core/constants/app_dimensions.dart';
import 'package:flutter_application_1_figma/core/extensions/double_extensions.dart';
import 'package:flutter_application_1_figma/core/resource/app_images.dart';

class HomeContent extends StatefulWidget {
  final bool isLightTheme;
  final ValueNotifier<bool> ifSkillsSelectedNotifier;

  const HomeContent({
    super.key,
    required this.isLightTheme,
    required this.ifSkillsSelectedNotifier,
  });

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  final lightTextColor = Color(0xff19191B);
  final darkTextColor = Color(0xffE9EBEC);

  @override
  Widget build(BuildContext context) {
    final currentTextColor = widget.isLightTheme
        ? lightTextColor
        : darkTextColor;

    final activeTabColor = widget.isLightTheme
        ? const Color(0xffD7D7D7)
        : const Color(0xff0C151D);

    return ValueListenableBuilder(
      valueListenable: widget.ifSkillsSelectedNotifier,
      builder: (context, value, child) {
        return Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: widget.isLightTheme ? Colors.white : Color(0xff171F26),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          widget.ifSkillsSelectedNotifier.value = false;
                        },
                        child: Container(
                          height: 58,
                          decoration: BoxDecoration(
                            color: value ? Colors.transparent : activeTabColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              'Portfolio',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: currentTextColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          widget.ifSkillsSelectedNotifier.value = true;
                        },
                        child: Container(
                          height: 58,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: value ? activeTabColor : Colors.transparent,
                          ),
                          child: Center(
                            child: Text(
                              'Skills',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: currentTextColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              AppDimensions.overHugePadding.verticalSpace,
              value
                  ? Column(
                      children: [
                        Image.asset(AppImages.picOne),
                        AppDimensions.largePadding.verticalSpace,
                        Image.asset(AppImages.picTwo),
                        AppDimensions.largePadding.verticalSpace,
                        Image.asset(AppImages.picThree),
                        AppDimensions.largePadding.verticalSpace,
                        Image.asset(AppImages.picFour),
                        AppDimensions.largePadding.verticalSpace,
                        Image.asset(AppImages.picFive),
                        AppDimensions.largePadding.verticalSpace,
                        Image.asset(AppImages.picSix),
                      ],
                    )
                  : GridView.count(
                      shrinkWrap:
                          true, // Указывает сетке занять только необходимое место
                      physics:
                          const NeverScrollableScrollPhysics(), // Отключает прокрутку внутри сетки
                      crossAxisCount: 2,
                      mainAxisSpacing: 20, // Отступ между строками
                      crossAxisSpacing: 16, // Отсту между колонками
                      childAspectRatio: 1.5,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: widget.isLightTheme
                              ? Image.asset(AppImages.picOne, fit: BoxFit.cover)
                              : Image.asset(
                                  AppImages.picDarkTheme,
                                  fit: BoxFit.cover,
                                ),
                        ),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            AppImages.picTwo,
                            fit: BoxFit.cover,
                          ),
                        ),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            AppImages.picThree,
                            fit: BoxFit.cover,
                          ),
                        ),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            AppImages.picFour,
                            fit: BoxFit.cover,
                          ),
                        ),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            AppImages.picFive,
                            fit: BoxFit.cover,
                          ),
                        ),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            AppImages.picSix,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
            ],
          ),
        );
      },
    );
  }
}
