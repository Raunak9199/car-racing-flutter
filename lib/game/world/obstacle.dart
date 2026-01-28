import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import '../racing_game.dart';
import '../utils/constants.dart';

class Obstacle extends SpriteComponent
    with HasGameReference<RacingGame>, CollisionCallbacks {
  final int lane;
  bool scored = false;

  Obstacle({required this.lane});

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    sprite = await game.loadSprite('obstacle.png');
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

    // Add collision detection
    add(RectangleHitbox(size: size * 0.8, position: size * 0.1));
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (game.isGameOver || game.isPaused) return;

    // Move downward
    position.y += GameConstants.obstacleSpeed * dt;

    // Score if passed the player
    if (!scored && position.y > game.player.position.y) {
      scored = true;
      game.updateScore(5);
    }

    // Remove when off screen
    if (position.y > GameConstants.gameHeight + size.y) {
      removeFromParent();
    }
  }
}
