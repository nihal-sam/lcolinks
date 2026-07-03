// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class TabIconData {
  TabIconData({
    required this.imagePath,
    this.index =
        0,
    required this.selectedImagePath,
    this.isSelected =
        false,
    this.animationController,
  });

  dynamic
      imagePath;
  dynamic
      selectedImagePath;
  bool
      isSelected;
  int index;
  AnimationController?
      animationController;

  static List<TabIconData>
      tabIconsList =
      <TabIconData>[
    TabIconData(
      imagePath: FontAwesomeIcons.house,
      selectedImagePath: FontAwesomeIcons.house,
      index: 0,
      isSelected: true,
      animationController: null,
    ),
    TabIconData(
      imagePath: FontAwesomeIcons.wallet,
      selectedImagePath: FontAwesomeIcons.wallet,
      index: 1,
      isSelected: false,
      animationController: null,
    ),
    TabIconData(
      imagePath: FontAwesomeIcons.solidFlag,
      selectedImagePath: FontAwesomeIcons.solidFlag,
      index: 2,
      isSelected: false,
      animationController: null,
    ),
    TabIconData(
      imagePath: FontAwesomeIcons.bars,
      selectedImagePath: FontAwesomeIcons.barsStaggered,
      index: 3,
      isSelected: false,
      animationController: null,
    ),
  ];
}
