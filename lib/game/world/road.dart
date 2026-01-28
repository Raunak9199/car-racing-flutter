import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../racing_game.dart';
import '../utils/constants.dart';

class Road extends PositionComponent with HasGameReference<RacingGame> {
  late RectangleComponent roadBackground;
  final List<LaneMarking> laneMarkings = [];

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Road background
    final roadLeft = (GameConstants.gameWidth - GameConstants.roadWidth) / 2;

    roadBackground = RectangleComponent(
      size: Vector2(GameConstants.roadWidth, GameConstants.gameHeight),
      position: Vector2(roadLeft, 0),
      paint: Paint()..color = GameConstants.roadColor,
    );
    add(roadBackground);

    // Create lane markings
    _createLaneMarkings();

    // Create side decorations
    _createDecorations();
  }

  void _createLaneMarkings() {
    final roadLeft = (GameConstants.gameWidth - GameConstants.roadWidth) / 2;

    // 3 lane lines (between 4 lanes)
    for (int i = 1; i <= 3; i++) {
      final x = roadLeft + (i * GameConstants.laneWidth);

      // Create multiple marking segments for scrolling effect
      for (int j = 0; j < 15; j++) {
        final marking = LaneMarking(
          position: Vector2(x, j * 60.0),
          lineIndex: i - 1,
        );
        laneMarkings.add(marking);
        add(marking);
      }
    }
  }

  void _createDecorations() {
    final roadLeft = (GameConstants.gameWidth - GameConstants.roadWidth) / 2;
    final roadRight = roadLeft + GameConstants.roadWidth;

    // Add trees/bushes on both sides
    for (int i = 0; i < 10; i++) {
      // Left side
      add(
        ScrollingDecoration(
          position: Vector2(
            game.random.nextDouble() * (roadLeft - 20),
            i * 100.0,
          ),
        ),
      );
      // Right side
      add(
        ScrollingDecoration(
          position: Vector2(
            roadRight +
                10 +
                game.random.nextDouble() *
                    (GameConstants.gameWidth - roadRight - 30),
            i * 100.0 + 50,
          ),
        ),
      );
    }
  }
}

class ScrollingDecoration extends PositionComponent
    with HasGameReference<RacingGame> {
  ScrollingDecoration({required Vector2 position}) : super(position: position);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    size = Vector2(20, 20);

    // Draw a simple bush/tree
    final paint = Paint()..color = Colors.green[800]!;
    add(CircleComponent(radius: 10, paint: paint));
    add(CircleComponent(radius: 7, position: Vector2(3, -5), paint: paint));
    add(CircleComponent(radius: 7, position: Vector2(-3, -5), paint: paint));
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (game.isGameOver || game.isPaused) return;

    position.y += GameConstants.roadScrollSpeed * dt;

    if (position.y > GameConstants.gameHeight) {
      position.y = -20;
    }
  }
}

class LaneMarking extends PositionComponent with HasGameReference<RacingGame> {
  final int lineIndex;
  late RectangleComponent line;

  LaneMarking({required Vector2 position, required this.lineIndex})
    : super(position: position);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    line = RectangleComponent(
      size: Vector2(4, 40),
      paint: Paint()
        ..color = GameConstants.laneMarkingColor
        ..style = PaintingStyle.fill,
    );
    add(line);
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (game.isGameOver || game.isPaused) return;

    // Scroll the lane marking downward
    position.y += GameConstants.roadScrollSpeed * dt;

    // Reset position when it goes off screen
    if (position.y > GameConstants.gameHeight) {
      position.y = -40;
    }
  }
}
