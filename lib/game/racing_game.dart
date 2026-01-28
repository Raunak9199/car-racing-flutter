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
    with HasCollisionDetection, KeyboardEvents, TapCallbacks {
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

      // Log active entities
      final enemyCount = children.whereType<EnemyCar>().length;
      final obstacleCount = children.whereType<Obstacle>().length;
      debugPrint('Active enemies: $enemyCount, obstacles: $obstacleCount');
    }
  }

  void updateScore(int points) {
    score += points;
    scoreText.updateScore(score);
  }

  void spawnEnemy() {
    debugPrint('Spawning enemy - Speed: $currentEnemySpeed, Score: $score');
    final lane = random.nextInt(4); // 4 lanes
    final enemy = EnemyCar(
      lane: lane,
      speed: currentEnemySpeed + random.nextDouble() * 100,
    );
    add(enemy);

    // Chance to spawn another enemy in a different lane as score increase
    if (score > 1000 && random.nextDouble() < 0.3) {
      int secondLane;
      do {
        secondLane = random.nextInt(4);
      } while (secondLane == lane);

      final secondEnemy = EnemyCar(
        lane: secondLane,
        speed: currentEnemySpeed + random.nextDouble() * 50,
      );
      add(secondEnemy);
    }
  }

  void spawnObstacle() {
    debugPrint('Spawning obstacle - Score: $score');
    final lane = random.nextInt(4);
    final obstacle = Obstacle(lane: lane);
    add(obstacle);

    // Chance to spawn another obstacle
    if (score > 500 && random.nextDouble() < 0.2) {
      int secondLane;
      do {
        secondLane = random.nextInt(4);
      } while (secondLane == lane);
      add(Obstacle(lane: secondLane));
    }
  }

  void increaseDifficulty() {
    final oldSpeed = currentEnemySpeed;
    if (currentEnemySpeed < 800) {
      // Cap at 800 instead of 1500 for better gameplay
      currentEnemySpeed *= GameConstants.speedIncreaseFactor;
      if (currentEnemySpeed > 800) {
        currentEnemySpeed = 800;
      }
    }
    debugPrint('Difficulty increased: $oldSpeed -> $currentEnemySpeed');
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
  void onTapDown(TapDownEvent event) {
    if (isGameOver) return;

    if (isPaused) {
      resumeGame();
      return;
    }

    _touchStartX = event.canvasPosition.x;
  }

  @override
  void onTapUp(TapUpEvent event) {
    if (_touchStartX == null || isGameOver || isPaused) return;

    final touchEndX = event.canvasPosition.x;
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
  void onTapCancel(TapCancelEvent event) {
    _touchStartX = null;
  }
}
