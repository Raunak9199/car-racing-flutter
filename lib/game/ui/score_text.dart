import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../utils/constants.dart';

class ScoreText extends TextComponent {
  int currentScore = 0;

  ScoreText()
    : super(
        text: 'Score: 0',
        position: Vector2(GameConstants.padding, GameConstants.padding),
        textRenderer: TextPaint(
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(color: Colors.black, blurRadius: 4, offset: Offset(2, 2)),
            ],
          ),
        ),
      );

  void updateScore(int score) {
    currentScore = score;
    text = 'Score: $score';
  }

  @override
  void update(double dt) {
    super.update(dt);
  }
}
