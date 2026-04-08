# 🎯 HangmanGame v2

![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)
![CLI](https://img.shields.io/badge/Platform-CLI-green)
![Async](https://img.shields.io/badge/Async-Await-purple)
![API](https://img.shields.io/badge/REST-API-orange)

An upgraded command-line Hangman game that fetches random words from a **live REST API**. Built to practice Dart's async programming model, HTTP networking, and JSON parsing — beyond the basics of the first version.

---

## 🆕 What Changed from v1

| | v1 | v2 |
|---|---|---|
| Word source | Hardcoded list | Live REST API |
| Programming model | Synchronous | `async/await` |
| JSON parsing | — | `dart:convert` |
| Error handling | — | `try/catch` + fallback |
| Attempts | 6 | 10 (for longer real words) |

---

## 🚀 Setup & Run

**Install the HTTP package:**
```bash
dart pub add http
```

**Clone and run:**
```bash
git clone https://github.com/Imad015/HangmanGame.git
cd HangmanGame
dart run main.dart
```

> Requires [Dart SDK](https://dart.dev/get-dart) installed on your machine.

---

## 🎮 How to Play

- On startup, a random word is fetched from `random-word-api.herokuapp.com`
- If the API is unreachable, the game falls back to a default word — no crash
- The word appears as dashes: `_ _ _ _ _ _`
- Enter one letter at a time
- You have **10 attempts** before game over

---

## 🧠 What I Learned

### New in v2
- **`Future<T>` and async/await** — understood how Dart handles asynchronous operations without blocking, and how to `await` a `Future<String>` before using its result in game logic.
- **HTTP requests with `package:http`** — made a real GET request, checked the status code, and consumed the response body as a string.
- **JSON decoding with `dart:convert`** — parsed the API's JSON array using `jsonDecode()` and cast it to `List<dynamic>` to extract the word.
- **try/catch with graceful fallback** — handled network failures without crashing; the game stays playable even when offline.
- **Function extraction** — moved the API call into its own `getRandomWord()` function, keeping `main()` clean and focused purely on game logic.

### Carried from v1
- Terminal I/O with `dart:io` (`stdin.readLineSync`, `stdout.write`)
- Input validation and null safety with `String?`
- List-based game state management
- While loop control flow with early return on win

---

## 🔧 Future Improvements

### Gameplay
- [ ] **Already-guessed tracking** — show all previously entered letters, warn on duplicate guesses
- [ ] **ASCII hangman art** — render the hangman figure step-by-step in the terminal
- [ ] **Word length filter** — use API query params to control difficulty (short/long words)
- [ ] **Hint system** — reveal one letter if the player is stuck

### Dart Skills
- [ ] **Unit tests** — test guess logic and fallback behavior with `package:test`, using `http.MockClient` to mock API responses
- [ ] **Flutter UI** — the async/await and `Future<T>` skills from this version map directly to `FutureBuilder` and state management in Flutter
- [ ] **Score persistence** — save results to a local JSON file using `dart:io` file operations

---

## 🛠️ Skills Practiced

**New in v2:** `async/await` · `Future<T>` · `HTTP GET` · `dart:convert` · `try/catch` · `package:http`

**From v1:** `dart:io` · `null safety` · `List operations` · `input validation` · `string manipulation`

---

## 📁 Project Structure

```
HangmanGame/
└── main.dart    # Single-file CLI game with async HTTP word fetching
```

---

## 👤 Author

**Imad015** — Dart practice project. Each version of this game targets a new layer of the language: v1 covered the basics, v2 adds async networking. Next stop: Flutter.
