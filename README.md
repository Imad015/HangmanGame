# 🎯 HangmanGame

![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)
![CLI](https://img.shields.io/badge/Platform-CLI-green)
![Status](https://img.shields.io/badge/Status-Complete-brightgreen)

A command-line Hangman game built with **pure Dart** — a personal project for practicing Dart fundamentals including I/O handling, collections, control flow, and randomization.

---

## 🚀 How to Run

```bash
git clone https://github.com/Imad015/HangmanGame.git
cd HangmanGame
dart run main.dart
```

> Requires [Dart SDK](https://dart.dev/get-dart) installed on your machine.

---

## 🎮 How to Play

- A random word is chosen at the start of each game
- The word is displayed as dashes: `_ _ _ _ _ _`
- Enter one letter at a time in the terminal
- You have **6 attempts** before the game is over
- Guess all letters correctly to win!

---

## 🧠 What I Learned

This project was built to sharpen my Dart skills. Here's what I practiced:

- **Randomization with `dart:math`** — used `Random()` to select words dynamically instead of hardcoding choices, applying randomization in a real context.
- **Terminal I/O with `dart:io`** — handled user input via `stdin.readLineSync()` and formatted terminal output with `stdout.write()`.
- **List management** — maintained a mutable `List<String>` as the game's display board and updated it in-place using index-based assignment.
- **Null safety** — validated nullable input (`String?`) and handled edge cases like empty strings and multi-character inputs using Dart's null-aware operators.
- **Game loop logic** — structured win/lose conditions, attempt tracking, and early exit cleanly inside a single `while` loop.
- **String manipulation** — iterated character by character over strings, compared characters, and rebuilt the display state on each turn.

---

## 🔧 Future Improvements

### Core Gameplay
- [ ] **Larger word bank** — load words from an external `.txt` or `.json` file using `dart:convert` instead of a hardcoded list
- [ ] **Difficulty levels** — easy (8 attempts, short words), medium (6), hard (4 + long words) with a selector at the start
- [ ] **ASCII hangman art** — render the hangman figure step-by-step as attempts decrease
- [ ] **Already-guessed tracking** — display all previously entered letters and warn on duplicate guesses

### Dart Skill Development
- [ ] **Flutter UI version** — migrate the game to Flutter to practice stateful widgets, `setState`, and UI layout — the natural next step in the Dart ecosystem
- [ ] **Score & leaderboard** — persist results to a local JSON file using `dart:io` file operations
- [ ] **Unit tests** — write tests with `package:test` for the guess logic and win/lose conditions as a first step into Dart testing
- [ ] **Categories** — add word categories (programming languages, countries, animals) and let the player choose

---

## 🛠️ Skills Practiced

`null safety` · `dart:io` · `dart:math` · `List operations` · `while loops` · `input validation` · `string manipulation` · `control flow`

---

## 📁 Project Structure

```
HangmanGame/
└── main.dart    # Single-file CLI game
```

---

## 👤 Author

**Imad015** — Dart practice project to build real-world intuition with the language before moving to Flutter.

> _"The best way to learn a language is to build something with it."_
