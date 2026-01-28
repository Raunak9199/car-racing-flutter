import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../racing_game.dart';
import '../utils/constants.dart';
import '../world/enemy_car.dart';
import '../world/obstacle.dart';

class PlayerCar extends PositionComponent
    with HasGameRef<RacingGame>, CollisionCallbacks {
  int currentLane = 1; // 0-3 lanes
  bool isMoving = false;
  Vector2? targetPosition;

  late RectangleComponent carBody;
  late RectangleComponent carWindow;
  late RectangleComponent leftWheel;
  late RectangleComponent rightWheel;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    size = Vector2(GameConstants.playerCarWidth, GameConstants.playerCarHeight);

    // Calculate initial position (centered in lane 1)
    final roadLeft = (GameConstants.gameWidth - GameConstants.roadWidth) / 2;
    final laneCenter =
        roadLeft +
        (currentLane * GameConstants.laneWidth) +
        (GameConstants.laneWidth / 2);

    position = Vector2(laneCenter - size.x / 2, GameConstants.playerStartY);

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
      paint: Paint()..color = GameConstants.playerCarColor,
    );
    add(carBody);

    // Car window
    carWindow = RectangleComponent(
      size: Vector2(size.x * 0.7, size.y * 0.25),
      position: Vector2(size.x * 0.15, size.y * 0.2),
      paint: Paint()..color = Colors.lightBlueAccent,
    );
    add(carWindow);

    // Left wheel
    leftWheel = RectangleComponent(
      size: Vector2(size.x * 0.2, size.y * 0.25),
      position: Vector2(0, size.y * 0.1),
      paint: Paint()..color = Colors.black,
    );
    add(leftWheel);

    // Right wheel
    rightWheel = RectangleComponent(
      size: Vector2(size.x * 0.2, size.y * 0.25),
      position: Vector2(size.x * 0.8, size.y * 0.1),
      paint: Paint()..color = Colors.black,
    );
    add(rightWheel);

    // Bottom wheels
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

  void moveLeft() {
    if (currentLane > 0 && !isMoving) {
      currentLane--;
      _moveToLane();
    }
  }

  void moveRight() {
    if (currentLane < 3 && !isMoving) {
      currentLane++;
      _moveToLane();
    }
  }

  void _moveToLane() {
    final roadLeft = (GameConstants.gameWidth - GameConstants.roadWidth) / 2;
    final laneCenter =
        roadLeft +
        (currentLane * GameConstants.laneWidth) +
        (GameConstants.laneWidth / 2);

    targetPosition = Vector2(laneCenter - size.x / 2, position.y);
    isMoving = true;
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (isMoving && targetPosition != null) {
      final direction = targetPosition! - position;
      final distance = direction.length;

      if (distance < 5) {
        position = targetPosition!;
        targetPosition = null;
        isMoving = false;
      } else {
        final velocity = direction.normalized() * GameConstants.playerSpeed;
        position.add(velocity * dt);
      }
    }
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);

    if (other is EnemyCar || other is Obstacle) {
      gameRef.gameOver();
    }
  }

  void reset() {
    currentLane = 1;
    isMoving = false;
    targetPosition = null;

    final roadLeft = (GameConstants.gameWidth - GameConstants.roadWidth) / 2;
    final laneCenter =
        roadLeft +
        (currentLane * GameConstants.laneWidth) +
        (GameConstants.laneWidth / 2);

    position = Vector2(laneCenter - size.x / 2, GameConstants.playerStartY);
  }
}
