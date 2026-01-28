import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../utils/constants.dart';

class Obstacle extends PositionComponent with CollisionCallbacks {
  final int lane;

  late PolygonComponent triangle;

  Obstacle({required this.lane});

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    size = Vector2(GameConstants.obstacleWidth, GameConstants.obstacleHeight);

    // Calculate position based on lane
    final roadLeft = (GameConstants.gameWidth - GameConstants.roadWidth) / 2;
    final laneCenter =
        roadLeft +
        (lane * GameConstants.laneWidth) +
        (GameConstants.laneWidth / 2);

    position = Vector2(
      laneCenter - size.x / 2,
      -size.y, // Start above screen
    );

    anchor = Anchor.topLeft;

    // Draw obstacle as a warning cone/triangle
    _drawObstacle();

    // Add collision detection
    add(RectangleHitbox(size: size * 0.8, position: size * 0.1));
  }

  void _drawObstacle() {
    // Draw a cone-like obstacle
    final cone = PolygonComponent([
      Vector2(size.x / 2, 0), // Top center
      Vector2(0, size.y), // Bottom left
      Vector2(size.x, size.y), // Bottom right
    ], paint: Paint()..color = GameConstants.obstacleColor);
    add(cone);

    // Add stripes to make it look like a traffic cone
    final stripe1 = RectangleComponent(
      size: Vector2(size.x * 0.8, size.y * 0.15),
      position: Vector2(size.x * 0.1, size.y * 0.3),
      paint: Paint()..color = Colors.white,
    );
    add(stripe1);

    final stripe2 = RectangleComponent(
      size: Vector2(size.x * 0.6, size.y * 0.15),
      position: Vector2(size.x * 0.2, size.y * 0.6),
      paint: Paint()..color = Colors.white,
    );
    add(stripe2);
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Move downward
    position.y += GameConstants.obstacleSpeed * dt;

    // Remove when off screen
    if (position.y > GameConstants.gameHeight + size.y) {
      removeFromParent();
    }
  }
}
