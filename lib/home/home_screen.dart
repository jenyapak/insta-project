import 'package:flutter/material.dart';
import 'package:flutter_application_1_figma/core/constants/app_dimensions.dart';
import 'package:flutter_application_1_figma/core/extensions/double_extensions.dart';
import 'package:flutter_application_1_figma/core/resource/app_images.dart';
import 'package:flutter_application_1_figma/home/widgets/home_content.dart';
import 'package:flutter_application_1_figma/home/widgets/home_profile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ifSkillsSelected = ValueNotifier<bool>(false);
  bool isLightTheme = true;

  final darkColor = Color(0xff0C151D);
  final lightColor = Color(0xffE9EBEC);

  final lightTextColor = Color(0xff3D3D3D);
  final darkTextColor = Color(0xffE9EBEC);

  void _changeTheme() {
    setState(() {});
    isLightTheme = !isLightTheme;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isLightTheme ? lightColor : darkColor,
      body: ValueListenableBuilder<bool>(
        valueListenable: ifSkillsSelected,
        builder: (context, isSkills, child) {
          return ListView(
            children: [
              GestureDetector(
                onTap: () {
                  _changeTheme();
                },
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isLightTheme ? Colors.white : Color(0xff171F26),
                  ),

                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Image.asset(
                      AppImages.iconTheme,
                      color: isLightTheme ? lightTextColor : darkTextColor,
                      scale: 2,
                    ),
                  ),
                ),
              ),
              AppDimensions.mediumPadding.verticalSpace,

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: HomeProfile(
                  isLightTheme: isLightTheme,
                  ifSkillsSelected: isSkills,
                ),
              ),
              AppDimensions.hugePadding.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      '7 \n Years of work \n experience',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isLightTheme ? lightTextColor : darkTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  Expanded(
                    child: Text(
                      '50+ \n Completed \n projects',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isLightTheme ? lightTextColor : darkTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  Expanded(
                    child: Text(
                      '7 \n Years of work \n experience',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isLightTheme ? lightTextColor : darkTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              AppDimensions.mediumPadding.verticalSpace,
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: isLightTheme
                              ? Color(0xffFBD144)
                              : Color(0xffFFE071),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Download CV',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: lightTextColor,
                              ),
                            ),
                            AppDimensions.smallPadding.horizontalSpace,
                            Image.asset(
                              AppImages.arrowDown,
                              scale: 1.5,
                              color: lightTextColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                    AppDimensions.largePadding.horizontalSpace,
                    Expanded(
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: isLightTheme
                              ? Color(0xffFFFFFF)
                              : Color(0xff171F26),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            'Contact me',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: isLightTheme
                                  ? lightTextColor
                                  : darkTextColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              AppDimensions.mediumPadding.verticalSpace,
              HomeContent(
                isLightTheme: isLightTheme,
                ifSkillsSelectedNotifier:
                    ifSkillsSelected, // Передаем сам объект notifier
              ),
            ],
          );
        },
      ),
    );
  }
}
