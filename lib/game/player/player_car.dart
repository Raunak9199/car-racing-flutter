import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import '../racing_game.dart';
import '../utils/constants.dart';
import '../world/enemy_car.dart';
import '../world/obstacle.dart';

class PlayerCar extends SpriteComponent
    with HasGameReference<RacingGame>, CollisionCallbacks {
  int currentLane = 1; // 0-3 lanes
  bool isMoving = false;
  Vector2? targetPosition;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Load sprite
    sprite = await game.loadSprite('Audi.png');

    // Set size
    size = Vector2(GameConstants.playerCarWidth, GameConstants.playerCarHeight);

    // Calculate initial position (centered in lane 1)
    final roadLeft = (GameConstants.gameWidth - GameConstants.roadWidth) / 2;
    final laneCenter =
        roadLeft +
        (currentLane * GameConstants.laneWidth) +
        (GameConstants.laneWidth / 2);

    position = Vector2(laneCenter - size.x / 2, GameConstants.playerStartY);

    anchor = Anchor.topLeft;

    // Add collision detection
    add(RectangleHitbox(size: size * 0.8, position: size * 0.1));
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
      game.gameOver();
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
