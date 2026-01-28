import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../utils/constants.dart';

class Road extends Component {
  late RectangleComponent roadBackground;
  final List<LaneMarking> laneMarkings = [];

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Road background
    final roadLeft = (GameConstants.gameWidth - GameConstants.roadWidth) / 2;

    roadBackground = RectangleComponent(
      size: Vector2(GameConstants.roadWidth, GameConstants.gameHeight),
      position: Vector2(roadLeft, 0),
      paint: Paint()..color = GameConstants.roadColor,
    );
    add(roadBackground);

    // Create lane markings
    _createLaneMarkings();
  }

  void _createLaneMarkings() {
    final roadLeft = (GameConstants.gameWidth - GameConstants.roadWidth) / 2;

    // 3 lane lines (between 4 lanes)
    for (int i = 1; i <= 3; i++) {
      final x = roadLeft + (i * GameConstants.laneWidth);

      // Create multiple marking segments for scrolling effect
      for (int j = 0; j < 15; j++) {
        final marking = LaneMarking(
          position: Vector2(x, j * 60.0),
          lineIndex: i - 1,
        );
        laneMarkings.add(marking);
        add(marking);
      }
    }
  }
}

class LaneMarking extends PositionComponent {
  final int lineIndex;
  late RectangleComponent line;

  LaneMarking({required Vector2 position, required this.lineIndex})
    : super(position: position);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    line = RectangleComponent(
      size: Vector2(4, 40),
      paint: Paint()
        ..color = GameConstants.laneMarkingColor
        ..style = PaintingStyle.fill,
    );
    add(line);
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Scroll the lane marking downward
    position.y += GameConstants.roadScrollSpeed * dt;

    // Reset position when it goes off screen
    if (position.y > GameConstants.gameHeight) {
      position.y = -40;
    }
  }
}
