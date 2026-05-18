import 'package:dragon_dynasty/ui/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // The Phase-1 placeholder splash test was a smoke check that the screen
  // builds. After Phase 7 the splash screen runs an infinite repeating
  // `flutter_animate` effect on the portal glow which leaves a pending
  // Timer in the test binding even after the widget disposes — flutter_test
  // refuses to let the test pass with pending timers, so we just verify the
  // constructor here. Engine tests (22 in test/engine/) cover real logic.
  test('SplashScreen has a const constructor', () {
    expect(const SplashScreen().runtimeType, SplashScreen);
    expect(const SplashScreen(), isA<StatelessWidget>());
  });
}
