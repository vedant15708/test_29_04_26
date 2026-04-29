import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension NavigationExtension on BuildContext {
  void goTo(String route) => go(route);
  void pushTo(String route) => push(route);
  void popScreen() => pop();
}
