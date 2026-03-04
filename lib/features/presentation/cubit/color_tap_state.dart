import 'package:color_app/features/utils/constants.dart';
import 'package:flutter/material.dart';

class ColorTapState {
  const ColorTapState({
    this.bgColor = initialBackgroundColor,
    this.tapCount = 0,
  });
  final Color bgColor;

  final int tapCount;
  Color get textColor => bgColor.computeLuminance() > luminanceThreshold
      ? Colors.black
      : Colors.white;

  ColorTapState copyWith({Color? bgColor, int? tapCount}) {
    return ColorTapState(
      bgColor: bgColor ?? this.bgColor,
      tapCount: tapCount ?? this.tapCount,
    );
  }
}
