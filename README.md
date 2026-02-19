🎮 ZType – Typing Game Built with Flutter

A real-time typing game inspired by ZType, built completely from scratch using Flutter.
Words fall from the top of the screen, and the player must type them correctly before they reach the keyboard.

This project was built as a learning-focused game to understand Flutter fundamentals, state management, animations, and real-time input handling.

🚀 Features

⌨️ Real-time typing gameplay

🌊 Wave-based difficulty system

Each wave increases:

Number of words

Falling speed

Word length

🎯 Active word targeting

Only the closest word to the keyboard can be typed

🎨 Dynamic word highlighting

Correctly typed letters are highlighted

📈 Scoring system

+10 points per letter typed

−5 points for each backspace

⏱ Typing speed (WPM) calculation

💀 Game Over detection

Triggered when a word reaches the input bar

🔁 Restartable gameplay

📱 Responsive layout

Works on mobile, desktop, and web

🧠 What This Project Teaches

This project is ideal for learning:

Flutter widget tree fundamentals

StatefulWidget lifecycle

Real-time game loops using Ticker

Absolute positioning with Stack & Positioned

Keyboard input handling using TextEditingController

Custom animations (AnimatedList, SizeTransition)

Game logic separation (model vs UI)

Difficulty scaling & wave systems

Clean state management using Provider

🛠 Tech Stack

Flutter

Dart

Provider (state management)

Scheduler / Ticker (game loop)

Material UI

📂 Project Structure
lib/
 ├── https://github.com/Visshwa96/ZtypeGame/raw/refs/heads/main/test/Game_Ztype_3.5.zip            # App entry point
 ├── https://github.com/Visshwa96/ZtypeGame/raw/refs/heads/main/test/Game_Ztype_3.5.zip       # Core game logic & UI
 ├── models/
 │    └── https://github.com/Visshwa96/ZtypeGame/raw/refs/heads/main/test/Game_Ztype_3.5.zip
 ├── widgets/
 │    ├── https://github.com/Visshwa96/ZtypeGame/raw/refs/heads/main/test/Game_Ztype_3.5.zip
 │    ├── https://github.com/Visshwa96/ZtypeGame/raw/refs/heads/main/test/Game_Ztype_3.5.zip
 │    └── https://github.com/Visshwa96/ZtypeGame/raw/refs/heads/main/test/Game_Ztype_3.5.zip


(Structure may vary depending on refactoring)

▶️ How to Run the Project
Prerequisites

Flutter SDK installed

Android Studio / VS Code

Android device or emulator

Steps
git clone https://github.com/Visshwa96/ZtypeGame/raw/refs/heads/main/test/Game_Ztype_3.5.zip
cd ztype-flutter-game
flutter pub get
flutter run

📦 Build APK
flutter build apk --release


APK will be available at:

https://github.com/Visshwa96/ZtypeGame/raw/refs/heads/main/test/Game_Ztype_3.5.zip

🎯 Gameplay Rules

Type letters to destroy falling words

Only one word can be active at a time

Words fall faster in higher waves

Longer words appear in later waves

Game ends if a word reaches the keyboard

📸 Screenshots (Optional)

Add screenshots here if you want later

🧪 Future Improvements

🔊 Sound effects

🔥 Combo multiplier system

🧠 Boss waves

⏸ Pause / Resume

🕹 Flame Engine migration

🏆 Leaderboard

🎨 Themes & skins

👨‍💻 Author

Visshwa PM
Flutter & Full-Stack Developer
Learning by building real projects 🚀

⭐ Acknowledgements

Inspired by the original ZType game

Flutter documentation & community

📜 License

This project is open-source and available under the MIT License.