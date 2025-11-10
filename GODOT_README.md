# 2D Side Scroller - Godot Game

A complete 2D platformer/side scroller game built with Godot Engine 4.2+.

## Features

- **Player Movement**: Smooth character controls with running and jumping
- **Physics**: Realistic gravity and momentum-based movement
- **Enemies**: Patrolling enemies with basic AI
- **Collectibles**: Coins scattered throughout the level
- **Camera System**: Smooth following camera with look-ahead
- **UI System**: Score tracking and health display
- **Game Over**: Death and respawn mechanics

## How to Play

### Controls
- **A / Left Arrow**: Move left
- **D / Right Arrow**: Move right
- **W / Space / Up Arrow**: Jump

### Gameplay
- Collect yellow coins to increase your score (10 points each)
- Avoid red enemies or you'll take damage
- You have 3 hearts of health
- Don't fall off the bottom of the level
- Jump between platforms to reach collectibles

## Project Structure

```
/
├── project.godot          # Main project configuration
├── icon.svg               # Project icon
├── scenes/                # Scene files
│   ├── main.tscn         # Main game level
│   ├── player.tscn       # Player character
│   ├── enemy.tscn        # Enemy character
│   ├── collectible.tscn  # Collectible coin
│   └── ui.tscn           # User interface
├── scripts/              # GDScript files
│   ├── player.gd         # Player movement and logic
│   ├── enemy.gd          # Enemy AI and behavior
│   ├── collectible.gd    # Collectible item logic
│   ├── camera.gd         # Camera follow script
│   └── ui.gd             # UI updates and game over
└── assets/               # Game assets (sprites, sounds)
    ├── sprites/
    └── sounds/
```

## Technical Details

### Player Mechanics
- **Speed**: 300 pixels/second
- **Jump Velocity**: -500 pixels/second
- **Gravity**: 980 pixels/second²
- **Acceleration**: 1500 pixels/second²
- **Friction**: 1200 pixels/second²

### Physics Layers
1. **Layer 1**: World (platforms, ground)
2. **Layer 2**: Player
3. **Layer 3**: Enemies
4. **Layer 4**: Collectibles

### Enemy Behavior
- Patrols back and forth within 200 pixels
- Turns around when hitting walls or ledges
- Deals 1 damage on contact with player
- Has 2 health points

## Getting Started

### Prerequisites
- Godot Engine 4.2 or higher
- Download from: https://godotengine.org/

### Running the Game
1. Open Godot Engine
2. Click "Import"
3. Navigate to this project folder
4. Select `project.godot`
5. Click "Import & Edit"
6. Press F5 or click the Play button

## Customization

### Adding Sprites
The game currently uses colored rectangles for visuals. To add sprites:

1. Create or download sprite sheets
2. Place them in `assets/sprites/`
3. Open the scene files (`.tscn`)
4. Select the AnimatedSprite2D nodes
5. Create new SpriteFrames and add your sprites
6. Configure animations (idle, run, jump, fall for player)

### Level Design
Edit `scenes/main.tscn` to:
- Add more platforms (duplicate existing StaticBody2D nodes)
- Place more enemies and collectibles
- Adjust platform positions
- Change colors and backgrounds

### Tweaking Gameplay
Modify constants in `scripts/player.gd`:
- `SPEED`: How fast the player moves
- `JUMP_VELOCITY`: How high the player jumps
- `ACCELERATION`: How quickly player reaches max speed
- `FRICTION`: How quickly player stops

## Future Enhancements

Possible additions:
- Double jump ability
- Power-ups (invincibility, speed boost)
- Multiple levels
- Moving platforms
- Checkpoints
- Sound effects and music
- Particle effects
- Boss battles
- Menus and level selection

## License

MIT License - Feel free to use and modify for your own projects!

## Credits

Built with Godot Engine - https://godotengine.org/
