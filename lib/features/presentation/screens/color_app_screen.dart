import 'package:color_app/features/presentation/cubit/color_tap_cubit.dart';
import 'package:color_app/features/presentation/cubit/color_tap_state.dart';
import 'package:color_app/features/presentation/widgets/animated_text.dart';
import 'package:color_app/features/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ColorAppScreen extends StatelessWidget {
  const ColorAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ColorTapCubit(),
      child: const _TestApplicationView(),
    );
  }
}

class _TestApplicationView extends StatelessWidget {
  const _TestApplicationView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ColorTapCubit, ColorTapState>(
      builder: (context, state) {
        return GestureDetector(
          onTap: context.read<ColorTapCubit>().changeColor,
          child: AnimatedContainer(
            duration: animationDuration,
            color: state.bgColor,
            child: Scaffold(
              backgroundColor: Colors.transparent,
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedText(
                      text: 'Hello there',
                      fontSize: titleFontSize,
                      fontWeight: FontWeight.bold,
                      color: state.textColor,
                      duration: animationDuration,
                    ),
                    const SizedBox(height: spacingSmall),
                    AnimatedText(
                      text: 'Taps: ${state.tapCount}',
                      fontSize: tapFontSize,
                      color: state.textColor,
                      duration: animationDuration,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
