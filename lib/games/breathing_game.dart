import 'dart:ui' as ui;
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

/// Breathing Game - Forest Theme
/// Handles the breathing exercise with avatar animation and forest background
class BreathingGame extends FlameGame with TapDetector, LongPressDetector {
  late AvatarComponent avatar;
  bool isBreathing = false;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Set background color (forest theme)
    camera.backdrop.add(RectangleComponent(
      size: size,
      paint: Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF8A9A5B).withOpacity(0.3), // Sage Green
            const Color(0xFFA67C52).withOpacity(0.3), // Soft Brown
          ],
        ).createShader(Rect.fromLTWH(0, 0, size.x, size.y)),
    ));

    // Add avatar to the center
    avatar = AvatarComponent()
      ..position = size / 2
      ..anchor = Anchor.center;
    await add(avatar);

    // TODO: Add parallax forest background
    // TODO: Add audio component
  }

  @override
  void onLongPressStart(LongPressStartInfo info) {
    super.onLongPressStart(info);
    startBreathing();
  }

  @override
  void onLongPressEnd(LongPressEndInfo info) {
    super.onLongPressEnd(info);
    stopBreathing();
  }

  @override
  void onLongPressCancel() {
    super.onLongPressCancel();
    stopBreathing();
  }

  void startBreathing() {
    isBreathing = true;
    avatar.startBreathing();
    // TODO: Start audio playback with fade-in
    // TODO: Trigger background sway animation
  }

  void stopBreathing() {
    isBreathing = false;
    avatar.stopBreathing();
    // TODO: Stop audio playback with fade-out
    // TODO: Stop background sway animation
  }
}

/// Avatar Component - Represents the meditating character
class AvatarComponent extends SpriteAnimationComponent with HasGameRef<BreathingGame> {
  late SpriteAnimation idleAnimation;
  late SpriteAnimation breathingAnimation;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Create placeholder animations using colored circles
    // TODO: Replace with actual sprite sheet when ready

    // For now, create a simple visual representation
    size = Vector2(200, 200);

    // Create idle animation (static placeholder)
    idleAnimation = await _createPlaceholderAnimation(
      color: const Color(0xFF8A9A5B),
      frames: 1,
    );

    // Create breathing animation (pulsing effect)
    breathingAnimation = await _createPlaceholderAnimation(
      color: const Color(0xFFA67C52),
      frames: 8,
    );

    animation = idleAnimation;
  }

  Future<SpriteAnimation> _createPlaceholderAnimation({
    required Color color,
    required int frames,
  }) async {
    // Create a simple colored circle as placeholder
    final sprites = <Sprite>[];

    // For breathing animation, create frames with different sizes to simulate breathing
    for (int i = 0; i < frames; i++) {
      final paint = Paint()..color = color;
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);

      // Calculate size variation for breathing effect
      final scaleFactor = frames > 1
          ? 1.0 + (0.2 * (i / frames)) // Gradually increase size
          : 1.0;

      final radius = 80.0 * scaleFactor;

      // Draw circle
      canvas.drawCircle(
        const Offset(100, 100),
        radius,
        paint,
      );

      // Draw simple face
      final facePaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill;

      // Eyes (closed for meditation)
      canvas.drawLine(
        const Offset(70, 90),
        const Offset(85, 90),
        facePaint..strokeWidth = 3,
      );
      canvas.drawLine(
        const Offset(115, 90),
        const Offset(130, 90),
        facePaint..strokeWidth = 3,
      );

      final picture = recorder.endRecording();
      final image = await picture.toImage(200, 200);
      sprites.add(Sprite(image));
    }

    return SpriteAnimation.spriteList(
      sprites,
      stepTime: 0.15, // 150ms per frame
      loop: true,
    );
  }

  void startBreathing() {
    animation = breathingAnimation;
  }

  void stopBreathing() {
    animation = idleAnimation;
  }
}
