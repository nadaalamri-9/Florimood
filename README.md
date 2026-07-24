# Florimood

A SwiftUI iOS app for tracking daily emotions and building healthier reflection habits, with a calm, nature-inspired design.

## Overview

Florimood asks a simple daily question, "How are you feeling today?", and turns the answer into a short self-care flow. The user picks one of four core emotions, and the app responds with tailored coping tools such as guided breathing exercises, gentle reflection questions, and a grounding technique.

## Core Features

- Daily mood check-in across four emotion categories: Joy, Anger, Fear, and Sadness
- Emotion-specific coping tools: guided breathing screens, gentle reflection questions, and a 5-4-3-2-1 grounding exercise
- "Capture the Moment" - attach a photo to a mood entry using the device camera
- Calendar and monthly views for reviewing mood history over time
- A day-by-day mood chart for visualizing emotional trends
- Daily streak tracking to encourage consistent check-ins
- Local notifications that remind the user to check in
- Day reflection sheets for short journal notes alongside a mood entry

## Tech Stack

- Swift
- SwiftUI
- Xcode (iOS project)
- Local, on-device data storage (no external backend or account system)

## Project Structure

```
Florimood/
├── Feelingapp.xcodeproj
└── Feelingapp/
    ├── Main Page/       # Home screen, calendar, monthly view, mood chart, streaks
    ├── Emotion Page/    # Anger, Fear, Joy, Sadness detail screens
    ├── Tips/            # Breathing exercises, grounding technique, reflection questions
    ├── Extra file/      # Mood model, mood store, camera picker, notifications, streak manager
    ├── Assets.xcassets
    └── FeelingappApp.swift
```

## Getting Started

### Requirements

- Xcode (latest stable version recommended)
- iOS Simulator or a physical iOS device

### Run the App

1. Clone the repository:

```
git clone https://github.com/nadaalamri-9/Florimood.git
```

2. Open `Feelingapp.xcodeproj` in Xcode.
3. Select an iOS Simulator (or a connected device) as the run target.
4. Build and run (Cmd + R).

## Current Scope

- Single-device, local-only mood tracking with no backend or account system
- Four emotion categories, each with its own tailored coping content
- Photo capture tied to individual mood entries

## Author

Nada Alamri
[github.com/nadaalamri-9](https://github.com/nadaalamri-9)
