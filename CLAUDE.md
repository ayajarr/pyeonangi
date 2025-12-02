# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**Pyeon-an-i (편안이)** is an interactive anxiety relief Flutter application that integrates gamification elements based on psychological grounding techniques. The app provides immediate sensory feedback (visual/auditory/haptic) through three core features: Breathing exercises, Thought Observation, and Body Scanning.

## Technical Stack

- **Framework**: Flutter (Dart)
- **Game Engine**: Flame Engine (v1.8.0+) for sprite animations, particle effects, and physics
- **State Management**: Riverpod (ConsumerStatefulWidget based)
- **Local Database**: Isar for activity logging
- **Audio**: flame_audio package
- **Additional**: table_calendar for activity tracking

## Development Commands

### Running the App
```bash
cd pyeonangi
flutter run
```

### Building
```bash
# Android
flutter build apk

# iOS
flutter build ios

# For release builds
flutter build apk --release
flutter build ios --release
```

### Code Generation (Isar Database)
```bash
# Generate Isar database schemas
flutter pub run build_runner build

# Watch for changes and rebuild
flutter pub run build_runner watch

# Clean and rebuild
flutter pub run build_runner build --delete-conflicting-outputs
```

### Testing
```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/path/to/test_file.dart
```

### Code Quality
```bash
# Analyze code
flutter analyze

# Format code
dart format .
```

## Architecture Overview

### App Structure
The app uses a Bottom Navigation Bar with 4 main tabs:

1. **Breathing Tab (호흡)** - Forest Theme
   - Flame GameWidget integration
   - `SpriteAnimationComponent` for avatar animations
   - `ParallaxComponent` for layered forest background
   - Long-press gesture triggers breathing animation + audio

2. **Thoughts Tab (생각)** - Space Theme
   - Flame GameWidget for particle effects
   - `ParticleSystemComponent` for stars/cosmic dust
   - Floating thought objects (bubbles/asteroids) using vector physics
   - No user interaction - passive observation

3. **Body Tab (신체)** - Vitruvian Man Theme
   - Flutter CustomPaint/Stack for body map
   - Touch detection on irregular shapes (body parts)
   - Bottom sheet for logging sensations
   - Data saved to Isar database

4. **My Tab** - Activity Log
   - `table_calendar` widget for monthly view
   - List view of daily activities
   - Isar queries for retrieving logged data

### State Management
- Use Riverpod providers for:
  - Audio playback state
  - Animation states
  - Database operations
  - Navigation state

### Database Schema
Isar collections to implement:
- `ActivityLog`: Store user interactions (breathing sessions, body scan logs)
- Fields: timestamp, activity type, duration, notes

### Asset Organization
```
assets/
  ├── images/
  │   ├── breathing/    # Forest sprites & backgrounds
  │   ├── thoughts/     # Space theme assets
  │   └── body/         # Vitruvian man illustration
  └── audio/
      ├── breathing.mp3
      └── ambient/
```

## Implementation Phases

### Phase 1: Project Setup ✓
- ✓ Flutter project initialized
- ✓ Dependencies added (flame, riverpod, isar, etc.)
- Next: Set up bottom navigation structure

### Phase 2: Breathing Room (Flame Integration)
- Create FlameGame class for breathing tab
- Implement touch/long-press input handling
- Add sprite animations and parallax background
- Integrate audio playback

### Phase 3: Thought Universe
- Create FlameGame class for thoughts tab
- Implement particle system for stars
- Add floating object spawning logic with random trajectories

### Phase 4: Body Scan & Data
- Design body map with hitbox regions
- Implement touch detection for body parts
- Create bottom sheet UI for sensation logging
- Set up Isar database schema
- Implement CRUD operations for activity logs

### Phase 5: My Page & Polish
- Integrate table_calendar
- Connect calendar to Isar queries
- Add haptic feedback throughout
- Replace placeholder assets with final artwork
- Performance optimization

## Design Guidelines

### Color Palette
- **Forest (Breathing)**: Muted earth tones - Sage Green (#8A9A5B), Soft Brown (#A67C52)
- **Space (Thoughts)**: Deep Indigo (#2E1A47), Violet (#5D3A9B)
- **Body**: Sepia/Paper texture (#F4ECD8)

### Typography
- UI elements: Clean sans-serif
- Body section titles: Serif for classical aesthetic

### Interactions
- All tap/touch events should include soft haptic feedback
- Smooth fade-in/fade-out transitions for audio
- Gentle animation curves for state changes

## Working with Non-Technical User (IMPORTANT)

**The user is a product planner/designer without development or visual asset production knowledge.**

### Asset & Resource Guidance Protocol

When any visual asset (sprite, background, animation, icon, etc.) is needed during development:

#### 1. **Explain WHY it's needed**
   - What feature/component requires this asset
   - How it will be used in the app (animation, static image, background, etc.)
   - What happens if we use a placeholder vs. final asset

#### 2. **Specify WHAT to create**
   - **Asset Type**: Sprite sheet / Single image / Background / Icon / etc.
   - **Visual Style**: Match the theme (Forest/Space/Body) with specific art direction
   - **Content Description**: Detailed description of what should be in the image
   - **Dimensions**: Exact pixel size (e.g., 512x512, 1920x1080)
   - **File Format**: PNG with transparency / JPG / WebP / SVG
   - **Resolution**: @2x, @3x for mobile, or specific DPI
   - **Color Requirements**: Transparent background / Specific color palette

#### 3. **Provide AI Generation Prompt**
   - Give ready-to-use prompt for Google Gemini/ImageFX/Imagen
   - Include: style, mood, composition, color scheme, technical requirements
   - **Example Format**:
     ```
     "Create a [type] of [subject] in [style] style.
     [Detailed visual description].
     Color palette: [colors].
     Mood: [mood].
     Composition: [layout details].
     Technical: [resolution/format requirements]"
     ```

#### 4. **Explain HOW to integrate**
   - Exact file path where to save (e.g., `assets/images/breathing/avatar_idle.png`)
   - Whether to update `pubspec.yaml` assets section
   - Code changes needed to reference the asset
   - For sprite sheets: Explain frame dimensions and count

#### 5. **Sprite Sheets - Special Instructions**
   When sprite animations are needed:
   - **Frame Count**: How many frames in the animation
   - **Frame Size**: Size of each individual frame (e.g., 128x128 pixels)
   - **Layout**: Horizontal strip / Grid (e.g., 4x4)
   - **Total Image Size**: Calculate total dimensions
   - **Frame Content**: Describe each key frame's pose/state
   - **Example AI Prompt for Sprite Sheet**:
     ```
     "Create a sprite sheet with 8 frames showing [character/object]
     [performing action]. Arrange in a horizontal strip.
     Each frame is 128x128 pixels. Total image: 1024x128 pixels.
     Style: [style description]. Background: transparent.
     Frames show: 1) [pose], 2) [pose], ... 8) [pose]"
     ```

#### 6. **Audio Assets**
   For sound effects or ambient audio:
   - **Audio Type**: Ambient loop / Sound effect / Music
   - **Duration**: Length in seconds
   - **Format**: MP3 / WAV / OGG
   - **Mood/Style**: Calming, nature sounds, space ambience, etc.
   - **Source Suggestions**: Freesound.org, AI music generators, royalty-free libraries
   - **Integration**: File path and code to load the audio

### Example Workflow

**Scenario**: "We need an avatar sprite for the breathing tab"

**Response Should Include**:

**WHY**: The breathing tab requires an animated character that performs inhale/exhale cycles when the user long-presses the screen. This creates visual feedback for the breathing exercise.

**WHAT**:
- **Type**: Sprite sheet (animation frames)
- **Style**: Peaceful meditating character, forest theme, calm and minimalist
- **Frames**: 8 frames (idle → inhale → peak → exhale → idle)
- **Frame Size**: 256x256 pixels each
- **Layout**: Horizontal strip (2048x256 total)
- **Format**: PNG with transparent background
- **Colors**: Earth tones matching forest palette (Sage Green #8A9A5B, Soft Brown #A67C52)

**AI PROMPT** (ready to paste):
```
Create a sprite sheet animation with 8 frames showing a person sitting in meditation pose, viewed from the side. Arrange frames horizontally. Each frame is 256x256 pixels (total image: 2048x256 pixels). Style: Minimalist, calming, soft illustration. Character has earth-tone clothing (sage green and soft brown). Background: fully transparent.

Frames sequence:
1. Idle pose, relaxed posture
2. Beginning to inhale, chest starts expanding
3. Mid-inhale, chest expanded
4. Peak inhale, full chest expansion
5. Starting to exhale, chest relaxing
6. Mid-exhale, returning to normal
7. End exhale, fully relaxed
8. Return to idle pose

Art style: Flat design, smooth gradients, peaceful and gentle aesthetic. No facial details needed, focus on body posture and breathing motion.
```

**WHERE TO SAVE**:
- Save as: `assets/images/breathing/avatar_breathing.png`
- Update `pubspec.yaml`:
  ```yaml
  flutter:
    assets:
      - assets/images/breathing/
  ```

**INTEGRATION**:
- Load in Flame: `SpriteAnimation.fromFrameData()`
- Frame data: 8 frames, each 256x256, from single horizontal strip
- Code reference: `lib/games/breathing_game.dart`

---

**Always provide this level of detail when requesting or discussing assets. Never assume the user knows technical specifications or how to create game-ready resources.**

## Important Notes

- **Flame Integration**: Tabs 1 & 2 require `GameWidget` wrapper to embed Flame games within Flutter
- **Audio Management**: Properly dispose audio players to prevent memory leaks
- **Isar Generators**: Run build_runner after modifying database schema annotations
- **Performance**: Profile frame rates on target devices; Flame games can be GPU-intensive
- **Assets**: Use placeholder colored rectangles initially; assets will be added in Phase 5
