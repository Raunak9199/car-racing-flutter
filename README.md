# 🏎️ Car Racing Game

A fun and addictive 2D car racing game built with Flutter and Flame!

## 🎮 Game Features

- **Simple Controls**: Tap left/right side of screen or use arrow keys
- **High-Quality Sprites**: Realistic top-down car sprites for player and enemies
- **Smooth Gameplay**: Responsive car movement with lane switching
- **Animated Enemies**: Police and Ambulance with flashing lights
- **Dynamic World**: Scrolling side decorations (trees/bushes)
- **Progressive Difficulty**: Multiple spawns and increasing speed
- **Collision Detection**: Avoid enemy cars and realistic traffic cones
- **Premium UI**: Modern glassmorphic pause and game over screens
- **Score System**: Earn points based on survival time

## 🚀 How to Run

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- A device/emulator to run the app

### Installation Steps

1. **Clone or download this project**

2. **Navigate to the project directory**
   ```bash
   cd car_racing_game
   ```

3. **Get dependencies**
   ```bash
   flutter pub get
   ```

4. **Run the game**
   ```bash
   flutter run
   ```

## 🎯 How to Play

### Controls

**Mobile/Touch Devices:**
- Tap on the **left side** of the screen to move left
- Tap on the **right side** of the screen to move right
- You can also **swipe left/right** to change lanes

**Desktop/Keyboard:**
- Press **Left Arrow** to move left
- Press **Right Arrow** to move right
- Press **Space** to pause the game

### Objective
- Avoid crashing into enemy cars (red) and obstacles (orange cones)
- Stay alive as long as possible to get a high score
- The game gets progressively harder as your score increases

## 📁 Project Structure

```
lib/
 ├── main.dart                          # App entry point
 ├── game/
 │    ├── racing_game.dart              # Main game logic
 │    ├── player/
 │    │     └── player_car.dart         # Player car component
 │    ├── world/
 │    │     ├── road.dart               # Road with lane markings
 │    │     ├── enemy_car.dart          # Enemy car spawning
 │    │     └── obstacle.dart           # Obstacle spawning
 │    ├── ui/
 │    │     ├── score_text.dart         # Score display
 │    │     ├── game_over_overlay.dart  # Game over screen
 │    │     └── pause_overlay.dart      # Pause menu
 │    └── utils/
 │          └── constants.dart          # Game configuration
```

## 🛠️ Customization

You can easily customize the game by editing `lib/game/utils/constants.dart`:

- **Speed**: Adjust `roadScrollSpeed`, `enemyMinSpeed`, etc.
- **Difficulty**: Change `difficultyIncreaseInterval` and `speedIncreaseFactor`
- **Visuals**: Modify colors for road, cars, and obstacles
- **Spawning**: Adjust `enemySpawnInterval` and `obstacleSpawnInterval`

## 🎨 Game Elements

- **Player Car**: Blue car that you control
- **Enemy Cars**: Red cars moving down the road
- **Obstacles**: Orange traffic cones
- **4 Lanes**: Switch between lanes to avoid collisions

## 🐛 Troubleshooting

If you encounter issues:

1. **Clean and rebuild**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

2. **Check Flutter version**
   ```bash
   flutter --version
   ```
   Make sure you're using Flutter 3.0.0 or higher.

3. **Verify dependencies**
   Ensure `flame: ^1.15.0` is in your `pubspec.yaml`

## 📱 Supported Platforms

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 🎓 Learning Resources

This game demonstrates:
- Flame game engine basics
- Component-based architecture
- Collision detection
- Game state management
- UI overlays in games
- Input handling (touch & keyboard)

## 🚀 Future Enhancements

Ideas for expanding the game:
- [ ] Power-ups (nitro boost, shield)
- [ ] Multiple car selections
- [ ] Sound effects and music
- [ ] Leaderboard (local/online)
- [ ] Different road themes
- [ ] Accelerometer controls
- [ ] Multiple difficulty levels

## 📄 License

This project is open source and available for learning purposes.

## 🤝 Contributing

Feel free to fork this project and add your own features!

---

**Enjoy the game! 🏁**


# 🏎️ QUICK START GUIDE

## Setup (3 Easy Steps!)

### 1. Install Flutter
If you don't have Flutter installed:
- Visit: https://docs.flutter.dev/get-started/install
- Follow instructions for your OS

### 2. Run These Commands
```bash
cd car_racing_game
flutter pub get
flutter run
```

### 3. Play!
- **Mobile**: Tap left/right to move
- **Desktop**: Use arrow keys

## Game Controls

### 📱 Mobile/Touch
- **Tap LEFT side** → Move left
- **Tap RIGHT side** → Move right
- **Swipe left/right** → Change lanes

### ⌨️ Keyboard
- **← Arrow** → Move left
- **→ Arrow** → Move right
- **Space** → Pause game

## Objective
🎯 **Avoid** red cars and orange cones
📈 **Score** points by surviving longer
⚡ **Difficulty** increases over time

## Tips for High Score
1. Stay in the middle lanes when possible
2. Look ahead to plan your moves
3. Don't panic - smooth movements are key
4. Watch for patterns in enemy spawning

## Need Help?
- Check README.md for detailed documentation
- All game settings are in: `lib/game/utils/constants.dart`

---

**Good luck and have fun! 🏁**