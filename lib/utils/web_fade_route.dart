import 'package:flutter/material.dart';

/// A lightweight, instant zero-latency page route for Flutter Web.
class WebFadeRoute<T> extends PageRouteBuilder<T> {
  WebFadeRoute({required WidgetBuilder builder})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) =>
              builder(context),
          transitionDuration: Duration.zero,
          reverseTransitionDuration: Duration.zero,
          transitionsBuilder: (context, animation, secondaryAnimation, child) =>
              child,
        );
}
