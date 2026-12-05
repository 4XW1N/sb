# SoundButton

Premium minimalist soundboard + voice changer for iPhone and iPad, built in SwiftUI from the design tokens in `design.md` ("Estilo de Elegância Espacial").

## Design system applied

| Token | Value | Use |
|-------|-------|-----|
| Background | `#581845` deep purple / `#F0EAD6` starlight | Adaptive app background |
| Surface | `#1C1C1E` space gray / `#FFFFFF` | Cards |
| Accent | `#E8C3BA` rose sand | Primary CTAs, selected states |
| Text | `#FFFFFF` / `#1C1C1E`, `#000080` muted | Typography |
| Radius | 12 / 24 / 36 px | Sound buttons / play button / record button |
| Icons | SF Symbols only (no emojis) | Per design system |

No emojis, no decorative gradients, flat colors only, subtle bounded shadows.

## Features

- **Soundboard** — 8 tactile synthesized sounds (Boom, Click, Ding, Chime, Buzz, Alert, Ping, Drum). Sounds are generated programmatically, so there are no audio assets to bundle. Haptics on every tap.
- **Voice Changer** — record your voice, choose an effect (Normal, Chipmunk, Deep, Robot, Echo, Reverb), and play it back through an AVAudioEngine effect chain (pitch, delay, reverb).
- **Universal** — runs natively on iPhone and iPad with adaptive grids and layouts.
- **Adaptive** — full light/dark color support.

## Requirements

- Xcode 15 or later on macOS
- iOS 16.0 deployment target
- A physical microphone is required for recording (simulator input may be silent depending on configuration)

## How to run

### Option A — Open the Swift Package directly (fastest)

1. In Xcode: **File → Open…** and select `SoundButtonApp/Package.swift`.
2. Xcode will create an iOS app scheme named **SoundButtonApp**.
3. Choose a simulator (e.g. iPhone 16, iPad Pro) or connect a device.
4. Press **Run**.

### Option B — Add to a new Xcode app project

1. Create **File → New → Project → App (iOS)**, SwiftUI, iOS 16+.
2. Copy the `Sources/SoundButtonApp/` folder into your project.
3. Add an `Info.plist` with the required microphone key (content below).

### Microphone permission (required)

Voice recording needs `NSMicrophoneUsageDescription`. In Xcode, select the target → **Info** → **Custom iOS Target Properties** and add:

- **Privacy - Microphone Usage Description**: `SoundButton needs access to the microphone to record your voice and apply voice effects.`

Then the app asks for permission when you first open the Voice Changer tab.

### Device deployment

For a physical device, select your Apple Development team in the project's **Signing & Capabilities** pane, then build and run.

## Project structure

```
SoundButtonApp/
├── Package.swift                      # Swift Package manifest (openable in Xcode)
├── README.md
└── Sources/SoundButtonApp/
    ├── SoundButtonApp.swift           # App entry point
    ├── Design/
    │   ├── Colors.swift               # Design tokens + semantics (light/dark)
    │   └── Interaction.swift # Press feedback modifier + haptics
    ├── Models/
    │   ├── Sound.swift                # Soundboard sound definitions
    │   └── VoiceEffect.swift          # Voice effect chain presets
    ├── Audio/
    │   ├── SoundGenerator.swift       # Procedural sound synthesis
    │   └── AudioManager.swift         # AVAudioEngine: play, record, effects
    └── Views/
        ├── ContentView.swift          # Tab container
        ├── SoundboardView.swift       # Sound grid
        ├── SoundButton.swift          # Individual sound button
        ├── EffectCard.swift           # Effect selection chip
        └── VoiceChangerView.swift     # Record + playback UI
```

## Notes

- The app uses `AVAudioSession` category `playAndRecord` with `.defaultToSpeaker`.
- Recordings are cached temporarily (`voice_recording.caf`) and overwritten on each new recording; capped at ~2 minutes for memory safety.
- Because sounds are synthesized at runtime, the app size stays tiny and there are no external asset dependencies.
