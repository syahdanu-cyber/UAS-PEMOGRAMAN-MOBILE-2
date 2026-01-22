import 'package:flutter/material.dart';

// Custom Page Route dengan Slide Transition
class SlidePageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;
  final SlideDirection direction;

  SlidePageRoute({
    required this.page,
    this.direction = SlideDirection.right,
  }) : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionDuration: const Duration(milliseconds: 350),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            Offset begin;
            switch (direction) {
              case SlideDirection.right:
                begin = const Offset(1.0, 0.0);
                break;
              case SlideDirection.left:
                begin = const Offset(-1.0, 0.0);
                break;
              case SlideDirection.up:
                begin = const Offset(0.0, 1.0);
                break;
              case SlideDirection.down:
                begin = const Offset(0.0, -1.0);
                break;
            }

            var curve = Curves.easeOutCubic;
            var tween = Tween(begin: begin, end: Offset.zero)
                .chain(CurveTween(curve: curve));
            var fadeTween = Tween<double>(begin: 0.0, end: 1.0)
                .chain(CurveTween(curve: curve));

            return SlideTransition(
              position: animation.drive(tween),
              child: FadeTransition(
                opacity: animation.drive(fadeTween),
                child: child,
              ),
            );
          },
        );
}

enum SlideDirection { right, left, up, down }

// Fade Scale Transition (untuk detail pages)
class FadeScalePageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  FadeScalePageRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionDuration: const Duration(milliseconds: 400),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            var curve = Curves.easeOutBack;
            var scaleTween = Tween<double>(begin: 0.9, end: 1.0)
                .chain(CurveTween(curve: curve));
            var fadeTween = Tween<double>(begin: 0.0, end: 1.0)
                .chain(CurveTween(curve: Curves.easeOut));

            return ScaleTransition(
              scale: animation.drive(scaleTween),
              child: FadeTransition(
                opacity: animation.drive(fadeTween),
                child: child,
              ),
            );
          },
        );
}

// Fade Transition sederhana
class FadePageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  FadePageRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionDuration: const Duration(milliseconds: 300),
          reverseTransitionDuration: const Duration(milliseconds: 250),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        );
}

// Slide Up Transition (untuk modal-style pages)
class SlideUpPageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  SlideUpPageRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionDuration: const Duration(milliseconds: 400),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            var curve = Curves.easeOutCubic;
            var slideTween = Tween<Offset>(
              begin: const Offset(0.0, 0.3),
              end: Offset.zero,
            ).chain(CurveTween(curve: curve));
            var fadeTween = Tween<double>(begin: 0.0, end: 1.0)
                .chain(CurveTween(curve: curve));

            return SlideTransition(
              position: animation.drive(slideTween),
              child: FadeTransition(
                opacity: animation.drive(fadeTween),
                child: child,
              ),
            );
          },
        );
}

// Zoom Page Transition
class ZoomPageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  ZoomPageRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionDuration: const Duration(milliseconds: 350),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            var curve = Curves.fastOutSlowIn;
            var scaleTween = Tween<double>(begin: 0.0, end: 1.0)
                .chain(CurveTween(curve: curve));
            var fadeTween = Tween<double>(begin: 0.0, end: 1.0)
                .chain(CurveTween(curve: curve));

            return ScaleTransition(
              scale: animation.drive(scaleTween),
              alignment: Alignment.center,
              child: FadeTransition(
                opacity: animation.drive(fadeTween),
                child: child,
              ),
            );
          },
        );
}

// Shared Axis Transition (Material Design 3 style)
class SharedAxisPageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;
  final SharedAxisType type;

  SharedAxisPageRoute({
    required this.page,
    this.type = SharedAxisType.horizontal,
  }) : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionDuration: const Duration(milliseconds: 400),
          reverseTransitionDuration: const Duration(milliseconds: 350),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            Offset beginOffset;
            switch (type) {
              case SharedAxisType.horizontal:
                beginOffset = const Offset(0.15, 0.0);
                break;
              case SharedAxisType.vertical:
                beginOffset = const Offset(0.0, 0.15);
                break;
              case SharedAxisType.scaled:
                return _buildScaledTransition(animation, child);
            }

            var curve = Curves.easeOutCubic;
            var slideTween = Tween<Offset>(begin: beginOffset, end: Offset.zero)
                .chain(CurveTween(curve: curve));
            var fadeTween = Tween<double>(begin: 0.0, end: 1.0)
                .chain(CurveTween(curve: curve));

            return SlideTransition(
              position: animation.drive(slideTween),
              child: FadeTransition(
                opacity: animation.drive(fadeTween),
                child: child,
              ),
            );
          },
        );

  static Widget _buildScaledTransition(Animation<double> animation, Widget child) {
    var curve = Curves.easeOutCubic;
    var scaleTween = Tween<double>(begin: 0.85, end: 1.0)
        .chain(CurveTween(curve: curve));
    var fadeTween = Tween<double>(begin: 0.0, end: 1.0)
        .chain(CurveTween(curve: curve));

    return ScaleTransition(
      scale: animation.drive(scaleTween),
      child: FadeTransition(
        opacity: animation.drive(fadeTween),
        child: child,
      ),
    );
  }
}

enum SharedAxisType { horizontal, vertical, scaled }

// Extension untuk Navigator
extension NavigatorExtension on BuildContext {
  Future<T?> pushSlide<T>(Widget page, {SlideDirection direction = SlideDirection.right}) {
    return Navigator.push<T>(
      this,
      SlidePageRoute(page: page, direction: direction),
    );
  }

  Future<T?> pushFadeScale<T>(Widget page) {
    return Navigator.push<T>(
      this,
      FadeScalePageRoute(page: page),
    );
  }

  Future<T?> pushFade<T>(Widget page) {
    return Navigator.push<T>(
      this,
      FadePageRoute(page: page),
    );
  }

  Future<T?> pushSlideUp<T>(Widget page) {
    return Navigator.push<T>(
      this,
      SlideUpPageRoute(page: page),
    );
  }

  Future<T?> pushZoom<T>(Widget page) {
    return Navigator.push<T>(
      this,
      ZoomPageRoute(page: page),
    );
  }

  Future<T?> pushSharedAxis<T>(Widget page, {SharedAxisType type = SharedAxisType.horizontal}) {
    return Navigator.push<T>(
      this,
      SharedAxisPageRoute(page: page, type: type),
    );
  }

  Future<T?> pushReplacementSlide<T, TO>(Widget page, {SlideDirection direction = SlideDirection.right}) {
    return Navigator.pushReplacement<T, TO>(
      this,
      SlidePageRoute(page: page, direction: direction),
    );
  }

  Future<T?> pushReplacementFade<T, TO>(Widget page) {
    return Navigator.pushReplacement<T, TO>(
      this,
      FadePageRoute(page: page),
    );
  }
}
