import 'package:animations/animations.dart' as animations;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppFadeThroughTransition {
  const AppFadeThroughTransition._();

  static CustomTransitionPage<T> transition<T>(
    Widget child,
    GoRouterState state,
  ) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 400),
      reverseTransitionDuration: const Duration(milliseconds: 350),
      transitionsBuilder: (
        context,
        animation,
        secondaryAnimation,
        child,
      ) {
        return animations.FadeThroughTransition(
          animation: animation,
          secondaryAnimation: secondaryAnimation,
          fillColor: Theme.of(context).scaffoldBackgroundColor,
          child: child,
        );
      },
    );
  }
}






