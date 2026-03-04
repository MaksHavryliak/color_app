import 'dart:math';
import 'package:color_app/features/presentation/cubit/color_tap_state.dart';
import 'package:color_app/features/utils/constants.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ColorTapCubit extends Cubit<ColorTapState> {
  ColorTapCubit() : super(const ColorTapState());

  final _random = Random();

  void changeColor() {
    HapticFeedback.lightImpact();
    emit(
      state.copyWith(
        bgColor: Color.fromRGBO(
          _random.nextInt(colorChannelMax),
          _random.nextInt(colorChannelMax),
          _random.nextInt(colorChannelMax),
          1,
        ),
        tapCount: state.tapCount + 1,
      ),
    );
  }
}
