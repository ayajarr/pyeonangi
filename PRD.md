# Product Requirements Document (PRD): "Pyeon-an-i" (Project Comfort)

## 1. Project Overview

- **App Name**: 편안이 (Pyeon-an-i)
    
- **Concept**: An interactive anxiety relief application integrating gamification elements based on psychological grounding techniques.
    
- **Core Value**: Providing immediate sensory feedback (visual/auditory/haptic) to alleviate anxiety through Breathing, Thought Observation, and Body Scanning.
    
- **Target Audience**: Users experiencing anxiety who need immediate grounding.
    

## 2. Technical Stack & Architecture (Mandatory)

To ensure the highest quality of animation and interactivity, the following stack is strictly required:

- **Framework**: **Flutter** (Dart) - Chosen for high-performance rendering and cross-platform UI.
    
- **Game Engine**: **Flame Engine** (v1.8.0+) - Used for the "Breathing" and "Thoughts" tabs to handle sprites, particle effects, and physics.
    
- **State Management**: **Riverpod** (ConsumerStatefulWidget based).
    
- **Local Database**: **Isar** or **Hive** - For storing "My Page" activity logs securely on the device.
    
- **Assets**:
    
    - Images: SVG for UI icons, PNG/WebP for Sprites.
        
    - Audio: `audioplayers` or `flame_audio` package for ambient sounds.
        

## 3. App Structure & Navigation

The app consists of a Bottom Navigation Bar with 4 distinct tabs.

### Tab 1: Breathing (호흡 - Forest Theme)

**Concept**: "An avatar meditating in a peaceful forest."

- **UI Layout**:
    
    - Background: High-quality parallax forest scene (layered).
        
    - Center: User avatar (Sprite component).
        
- **Interaction**:
    
    - **Gesture**: `Long Press` (Touch & Hold) on the screen/avatar.
        
    - **Action**:
        
        - While Pressed:
            
            - Avatar plays "Inhale/Exhale" animation loop.
                
            - Background leaves/trees sway (wind effect).
                
            - Audio: Peaceful breathing sound mixed with wind/nature ASMR fades in.
                
        - On Release:
            
            - Animation slows to idle.
                
            - Audio fades out.
                
- **Technical Requirement (Flame)**:
    
    - Use `SpriteAnimationComponent` for the avatar.
        
    - Use `ParallaxComponent` for the background depth.
        

### Tab 2: Thoughts (생각 - Space Theme)

**Concept**: "Observing thoughts floating in the vast universe."

- **UI Layout**:
    
    - Background: Deep space with twinkling stars (Shader or Particle system).
        
    - Center: Avatar wearing a space suit or floating (Idle animation).
        
- **Interaction**:
    
    - **Visuals**: "Thoughts" appear as floating objects (e.g., bubbles, asteroids, or text clouds) drifting past the avatar.
        
    - **Physics**: Objects should float randomly using vector physics, not interacting with the user, symbolizing "letting thoughts pass."
        
- **Technical Requirement (Flame)**:
    
    - Use `ParticleSystemComponent` for stars/dust.
        
    - Spawn objects randomly outside the screen bounds and move them across.
        

### Tab 3: Body (신체 - Vitruvian Man Theme)

**Concept**: "Body Scan technique using visual mapping."

- **UI Layout**:
    
    - Center: A styled illustration resembling Leonardo da Vinci's _Vitruvian Man_ (or a stylized anatomical drawing).
        
- **Interaction**:
    
    - **Touch Areas**: Divide the image into hitboxes (Head, Chest, Arms, Stomach, Legs).
        
    - **Response**:
        
        - On Tap: The specific body part highlights or plays a subtle twitch animation.
            
        - Modal/Sheet: A bottom sheet opens to log the sensation (e.g., "Tense", "Hot", "Painful", "Relaxed").
            
- **Technical Requirement (Flutter CustomPaint)**:
    
    - Use `Stack` or `CustomPainter` to detect touches on specific irregular shapes (body parts).
        

### Tab 4: My (Activity Log)

**Concept**: "Tracking the journey of peace."

- **UI Layout**:
    
    - Top: Monthly Calendar View (use `table_calendar` package).
        
    - Bottom: List of activities done on the selected date.
        
- **Data**:
    
    - Automatically log specific events (e.g., "10 mins breathing", "Logged chest tension").
        

## 4. Design Guidelines

- **Color Palette**: Muted earth tones (Sage Green, Soft Brown) for Forest; Deep Indigo/Violet for Space; Sepia/Paper texture for Body.
    
- **Typography**: Clean, sans-serif for UI; Serif for the "Body" section titles (Classic look).
    
- **Feedback**: Soft haptic feedback on all interactions.
    

## 5. Implementation Phases (Step-by-Step for Claude Code)

**Phase 1: Project Setup & Assets**

- Initialize Flutter project with `flame`, `flutter_riverpod`, `isar`.
    
- Set up the bottom navigation structure.
    
- Create placeholder assets (colored boxes) for where sprites will go.
    

**Phase 2: The Breathing Room (Flame Integration)**

- Implement the Flame Game Loop within the first tab.
    
- Create the "Touch to Breathe" logic (Input listener -> Animation State change).
    

**Phase 3: The Thought Universe**

- Implement the Space scene with a particle generator.
    
- Add random floating object logic.
    

**Phase 4: Body Scan & Data**

- Implement the interactive body map.
    
- Set up the Isar database schema (`ActivityLog`).
    
- Connect the logging UI to the database.
    

**Phase 5: Polish**

- Replace placeholders with final/generated assets.
    
- Add sound effects (`flame_audio`).
    
- Optimize performance.
    

**Note to Agent**: Start by confirming the project structure and setting up the dependencies. Use `flutter pub add` commands.