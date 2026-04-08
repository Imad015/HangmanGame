import 'dart:math';
import 'dart:io';

void main() {
  List<String> words = ['python', 'javascript', 'css'];
  int attempts = 6;

  final random = Random();
  final word = words[random.nextInt(words.length)];

  List<String> display = List.filled(word.length, '-');
  while (attempts > 0) {
    print("\nWord: ${display.join(' ')}  |  Attempts left: $attempts");
    stdout.write("Enter a letter: "); 
    String? input = stdin.readLineSync()?.toLowerCase();

    if (input == null || input.isEmpty || input.length > 1) {
      print("Please enter exactly one character");
      continue;
    }

    bool found = false;
    for (var i = 0; i < word.length; i++) {
      if (input == word[i]) {
        display[i] = input;
        found = true; 
      }
    }

    if (found) {
      print("✅ Correct!");
    } else {
      print("❌ Wrong guess!");
      attempts--;
    }

    if (!display.contains('-')) {
      print("\n🎉 Congratulations! You won. The word was: $word");
      return;
    }
  }
  print('\n💀 Game Over! The word was: $word');
}
