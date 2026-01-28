import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../racing_game.dart';
import '../utils/constants.dart';

class EnemyCar extends PositionComponent
    with HasGameReference<RacingGame>, CollisionCallbacks {
  final int lane;
  final double speed;
  bool scored = false;

  static const List<String> enemySprites = [
    'Black_viper.png',
    'Car.png',
    'Mini_truck.png',
    'Mini_van.png',
    'taxi.png',
    'truck.png',
  ];

  static const List<String> animatedEnemies = ['Police', 'Ambulance'];

  EnemyCar({required this.lane, required this.speed});

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    size = Vector2(GameConstants.enemyCarWidth, GameConstants.enemyCarHeight);

    // Pick random car type
    final random = game.random;
    bool isAnimated =
        random.nextDouble() < 0.3; // 30% chance for police/ambulance

    try {
      if (isAnimated) {
        final type = animatedEnemies[random.nextInt(animatedEnemies.length)];

        final frames = <Sprite>[];
        for (var i = 1; i <= 3; i++) {
          frames.add(await game.loadSprite('${type}_animation/$i.png'));
        }
        final spriteAnimation = SpriteAnimation.spriteList(
          frames,
          stepTime: 0.1,
        );

        final animComponent = SpriteAnimationComponent(
          animation: spriteAnimation,
          size: size,
        );
        add(animComponent);
        // Face south
        animComponent.flipVertically();
      } else {
        final spriteName = enemySprites[random.nextInt(enemySprites.length)];
        final sprite = await game.loadSprite(spriteName);
        final spriteComponent = SpriteComponent(sprite: sprite, size: size);
        add(spriteComponent);
        // Face south
        spriteComponent.flipVertically();
      }
    } catch (e) {
      debugPrint('Error loading enemy car sprite: $e');
      // Fallback to a simple colored rectangle
      add(RectangleComponent(size: size, paint: Paint()..color = Colors.red));
    }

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
    position.y += speed * dt;

    // Score if passed the player
    if (!scored && position.y > game.player.position.y) {
      scored = true;
      game.updateScore(10);
    }

    // Remove when off screen
    if (position.y > GameConstants.gameHeight + size.y) {
      removeFromParent();
    }
  }
}
