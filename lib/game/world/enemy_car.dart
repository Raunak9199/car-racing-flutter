import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../utils/constants.dart';

class EnemyCar extends PositionComponent with CollisionCallbacks {
  final int lane;
  final double speed;

  late RectangleComponent carBody;
  late RectangleComponent carWindow;

  EnemyCar({required this.lane, required this.speed});

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    size = Vector2(GameConstants.enemyCarWidth, GameConstants.enemyCarHeight);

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

    // Draw car
    _drawCar();

    // Add collision detection
    add(RectangleHitbox(size: size * 0.8, position: size * 0.1));
  }

  void _drawCar() {
    // Car body
    carBody = RectangleComponent(
      size: Vector2(size.x, size.y * 0.7),
      position: Vector2(0, size.y * 0.15),
      paint: Paint()..color = GameConstants.enemyCarColor,
    );
    add(carBody);

    // Car window
    carWindow = RectangleComponent(
      size: Vector2(size.x * 0.7, size.y * 0.25),
      position: Vector2(size.x * 0.15, size.y * 0.55),
      paint: Paint()..color = Colors.orangeAccent,
    );
    add(carWindow);

    // Wheels
    add(
      RectangleComponent(
        size: Vector2(size.x * 0.2, size.y * 0.25),
        position: Vector2(0, size.y * 0.1),
        paint: Paint()..color = Colors.black,
      ),
    );
    add(
      RectangleComponent(
        size: Vector2(size.x * 0.2, size.y * 0.25),
        position: Vector2(size.x * 0.8, size.y * 0.1),
        paint: Paint()..color = Colors.black,
      ),
    );
    add(
      RectangleComponent(
        size: Vector2(size.x * 0.2, size.y * 0.25),
        position: Vector2(0, size.y * 0.65),
        paint: Paint()..color = Colors.black,
      ),
    );
    add(
      RectangleComponent(
        size: Vector2(size.x * 0.2, size.y * 0.25),
        position: Vector2(size.x * 0.8, size.y * 0.65),
        paint: Paint()..color = Colors.black,
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Move downward
    position.y += speed * dt;

    // Remove when off screen
    if (position.y > GameConstants.gameHeight + size.y) {
      removeFromParent();
    }
  }
}
