import 'package:flutter/material.dart';

class GameConstants {
  // Screen dimensions
  static const double gameWidth = 400.0;
  static const double gameHeight = 800.0;

  // Road
  static const double roadWidth = 300.0;
  static const double laneWidth = 75.0;
  static const double roadScrollSpeed = 300.0;

  // Player car
  static const double playerCarWidth = 50.0;
  static const double playerCarHeight = 100.0;
  static const double playerSpeed = 400.0;
  static const double playerStartY = 600.0;

  // Enemy cars
  static const double enemyCarWidth = 50.0;
  static const double enemyCarHeight = 100.0;
  static const double enemyMinSpeed = 200.0;
  static const double enemyMaxSpeed = 400.0;
  static const double enemySpawnInterval = 1.5;

  // Obstacles
  static const double obstacleWidth = 40.0;
  static const double obstacleHeight = 40.0;
  static const double obstacleSpeed = 250.0;
  static const double obstacleSpawnInterval = 2.0;

  // Game settings
  static const int pointsPerSecond = 10;
  static const double difficultyIncreaseInterval = 10.0;
  static const double speedIncreaseFactor = 1.1;

  // Colors
  static const Color roadColor = Color(0xFF2C3E50);
  static const Color grassColor = Color(0xFF27AE60);
  static const Color laneMarkingColor = Colors.white;
  static const Color playerCarColor = Color(0xFF3498DB);
  static const Color enemyCarColor = Color(0xFFE74C3C);
  static const Color obstacleColor = Color(0xFFF39C12);

  // UI
  static const double buttonHeight = 50.0;
  static const double buttonWidth = 200.0;
  static const double padding = 20.0;
}
