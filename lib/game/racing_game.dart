import 'dart:async';
import 'dart:math';
import 'package:flame/camera.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'player/player_car.dart';
import 'world/road.dart';
import 'world/enemy_car.dart';
import 'world/obstacle.dart';
import 'ui/score_text.dart';
import 'utils/constants.dart';

class RacingGame extends FlameGame
    with HasCollisionDetection, KeyboardEvents, TapDetector {
  late PlayerCar player;
  late Road road;
  late ScoreText scoreText;

  int score = 0;
  double enemySpawnTimer = 0;
  double obstacleSpawnTimer = 0;
  double difficultyTimer = 0;
  double currentEnemySpeed = GameConstants.enemyMinSpeed;
  bool isGameOver = false;
  bool isPaused = false;

  final Random random = Random();

  @override
  Color backgroundColor() => GameConstants.grassColor;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Set fixed camera size
    camera.viewport = FixedResolutionViewport(
      resolution: Vector2(GameConstants.gameWidth, GameConstants.gameHeight),
    );

    // Add road
    road = Road();
    await add(road);

    // Add player
    player = PlayerCar();
    await add(player);

    // Add score text
    scoreText = ScoreText();
    await add(scoreText);

    // Start the game
    resumeEngine();
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (isGameOver || isPaused) return;

    // Update score
    score += (GameConstants.pointsPerSecond * dt).round();
    scoreText.updateScore(score);

    // Spawn enemies
    enemySpawnTimer += dt;
    if (enemySpawnTimer >= GameConstants.enemySpawnInterval) {
      spawnEnemy();
      enemySpawnTimer = 0;
    }

    // Spawn obstacles
    obstacleSpawnTimer += dt;
    if (obstacleSpawnTimer >= GameConstants.obstacleSpawnInterval) {
      spawnObstacle();
      obstacleSpawnTimer = 0;
    }

    // Increase difficulty over time
    difficultyTimer += dt;
    if (difficultyTimer >= GameConstants.difficultyIncreaseInterval) {
      increaseDifficulty();
      difficultyTimer = 0;
    }
  }

  void spawnEnemy() {
    final lane = random.nextInt(4); // 4 lanes
    final enemy = EnemyCar(
      lane: lane,
      speed: currentEnemySpeed + random.nextDouble() * 100,
    );
    add(enemy);
  }

  void spawnObstacle() {
    final lane = random.nextInt(4);
    final obstacle = Obstacle(lane: lane);
    add(obstacle);
  }

  void increaseDifficulty() {
    currentEnemySpeed *= GameConstants.speedIncreaseFactor;
  }

  void gameOver() {
    if (isGameOver) return;
    isGameOver = true;
    pauseEngine();
    overlays.add('GameOver');
  }

  void restartGame() {
    isGameOver = false;
    score = 0;
    currentEnemySpeed = GameConstants.enemyMinSpeed;
    enemySpawnTimer = 0;
    obstacleSpawnTimer = 0;
    difficultyTimer = 0;

    // Remove all enemies and obstacles
    children.whereType<EnemyCar>().toList().forEach((enemy) {
      enemy.removeFromParent();
    });
    children.whereType<Obstacle>().toList().forEach((obstacle) {
      obstacle.removeFromParent();
    });

    // Reset player position
    player.reset();

    overlays.remove('GameOver');
    resumeEngine();
  }

  void pauseGame() {
    if (isGameOver) return;
    isPaused = true;
    pauseEngine();
    overlays.add('PauseMenu');
  }

  void resumeGame() {
    isPaused = false;
    overlays.remove('PauseMenu');
    resumeEngine();
  }

  @override
  KeyEventResult onKeyEvent(
    KeyEvent event,
    Set<LogicalKeyboardKey> keysPressed,
  ) {
    if (isGameOver || isPaused) return KeyEventResult.ignored;

    final isKeyDown = event is KeyDownEvent;

    // Handle arrow keys for player movement
    if (isKeyDown) {
      if (keysPressed.contains(LogicalKeyboardKey.arrowLeft)) {
        player.moveLeft();
        return KeyEventResult.handled;
      } else if (keysPressed.contains(LogicalKeyboardKey.arrowRight)) {
        player.moveRight();
        return KeyEventResult.handled;
      } else if (keysPressed.contains(LogicalKeyboardKey.space)) {
        pauseGame();
        return KeyEventResult.handled;
      }
    }

    return KeyEventResult.ignored;
  }

  // Touch controls
  double? _touchStartX;

  @override
  void onTapDown(TapDownInfo info) {
    if (isGameOver) return;

    if (isPaused) {
      resumeGame();
      return;
    }

    _touchStartX = info.eventPosition.global.x;
  }

  @override
  void onTapUp(TapUpInfo info) {
    if (_touchStartX == null || isGameOver || isPaused) return;

    final touchEndX = info.eventPosition.global.x;
    final difference = touchEndX - _touchStartX!;

    // Swipe threshold
    if (difference.abs() > 50) {
      if (difference > 0) {
        player.moveRight();
      } else {
        player.moveLeft();
      }
    } else {
      // Tap on left or right side of screen
      if (touchEndX < size.x / 2) {
        player.moveLeft();
      } else {
        player.moveRight();
      }
    }

    _touchStartX = null;
  }

  @override
  void onTapCancel() {
    _touchStartX = null;
  }
}
