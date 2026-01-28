import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../racing_game.dart';
import '../utils/constants.dart';

class ScoreText extends TextComponent with HasGameReference<RacingGame> {
  int currentScore = 0;

  ScoreText()
    : super(
        text: 'Score: 0',
        anchor: Anchor.topCenter,
        position: Vector2(GameConstants.gameWidth / 2, GameConstants.padding),
        textRenderer: TextPaint(
          style: const TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
            shadows: [
              Shadow(
                color: Colors.black54,
                blurRadius: 10,
                offset: Offset(2, 2),
              ),
              Shadow(
                color: Color(0xFF3498DB),
                blurRadius: 5,
                offset: Offset(0, 0),
              ),
            ],
          ),
        ),
      );

  void updateScore(int score) {
    currentScore = score;
    text = 'Score: $score';
  }

  // @override
  // void update(double dt) {
  //   super.update(dt);
  // }
}
