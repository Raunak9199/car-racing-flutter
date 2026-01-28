import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'game/racing_game.dart';
import 'game/ui/game_over_overlay.dart';
import 'game/ui/pause_overlay.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Car Racing Game',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Arial'),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final RacingGame _game;

  @override
  void initState() {
    super.initState();
    _game = RacingGame();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GameWidget(
        game: _game,
        overlayBuilderMap: {
          'GameOver': (context, game) =>
              GameOverOverlay(game: game as RacingGame),
          'PauseMenu': (context, game) =>
              PauseOverlay(game: game as RacingGame),
        },
      ),
    );
  }
}
