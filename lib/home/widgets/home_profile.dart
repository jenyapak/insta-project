import 'package:flutter/material.dart';
import 'package:flutter_application_1_figma/core/constants/app_dimensions.dart';
import 'package:flutter_application_1_figma/core/extensions/double_extensions.dart';
import 'package:flutter_application_1_figma/core/resource/app_images.dart';

class HomeProfile extends StatefulWidget {
  const HomeProfile({
    super.key,
    required this.isLightTheme,
    required this.ifSkillsSelected,
  });

  final bool isLightTheme;
  final bool ifSkillsSelected;

  @override
  State<HomeProfile> createState() => _HomeProfileState();
}

class _HomeProfileState extends State<HomeProfile> {
  final lightTextColor = Color(0xff575757);
  final darkTextColor = Color(0xffE9EBEC);

  @override
  Widget build(BuildContext context) {
    final avatar = Stack(
      children: [
        Container(
          height: 120,
          width: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xffF7D039),
          ),
        ),
        Positioned(
          top: 3,
          bottom: 3,
          left: 3,
          right: 3,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),
        ),
        Positioned(
          top: 6,
          bottom: 6,
          left: 6,
          right: 6,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: Image.asset(AppImages.avatar),
          ),
        ),
      ],
    );

    final info = Column(
      crossAxisAlignment: widget.ifSkillsSelected
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          'Victor Alvarado',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w600,
            color: widget.isLightTheme ? lightTextColor : darkTextColor,
          ),
        ),

        Text(
          'Software Engineer',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: widget.isLightTheme ? lightTextColor : darkTextColor,
          ),
        ),
        AppDimensions.smallPadding.verticalSpace,
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              AppImages.gitHub,
              height: 24,
              width: 24,
              fit: BoxFit.contain,
              color: widget.isLightTheme ? lightTextColor : Color(0xffA3ABB2),
            ),
            AppDimensions.mediumPadding.horizontalSpace,
            Image.asset(
              AppImages.vector,
              height: 24,
              width: 24,
              fit: BoxFit.contain,
              color: widget.isLightTheme ? lightTextColor : Color(0xffA3ABB2),
            ),
            AppDimensions.mediumPadding.horizontalSpace,
            Image.asset(
              AppImages.linkeDin,
              height: 24,
              width: 24,
              fit: BoxFit.contain,
              color: widget.isLightTheme ? lightTextColor : Color(0xffA3ABB2),
            ),
            AppDimensions.mediumPadding.horizontalSpace,
            Image.asset(
              AppImages.youTube,
              height: 24,
              width: 24,
              fit: BoxFit.contain,
              color: widget.isLightTheme ? lightTextColor : Color(0xffA3ABB2),
            ),
          ],
        ),
      ],
    );
    return widget.ifSkillsSelected
        ? Column(
            // РЕЖИМ SKILLS (ВСЁ ДРУГ ПОД ДРУГОМ)
            children: [avatar, AppDimensions.mediumPadding.verticalSpace, info],
          )
        : Row(
            // РЕЖИМ GRID (ВСЁ В ЛИНЮ)
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              avatar,
              AppDimensions.largePadding.horizontalSpace,
              Expanded(child: info),
            ],
          );
  }
}
