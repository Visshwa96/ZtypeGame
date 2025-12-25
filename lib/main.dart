import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:english_words/english_words.dart';

void main() {
  runApp(const ZTypeApp());
}

/* ===========================
   APP ROOT
=========================== */

class ZTypeApp extends StatelessWidget {
  const ZTypeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const GamePage(),
    );
  }
}

/* ===========================
   GAME PAGE
=========================== */

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

/* ===========================
   MODEL
=========================== */

class FallingWord {
  String text;
  double x;
  double y;
  double speed;
  double drift;

  FallingWord({
    required this.text,
    required this.x,
    required this.y,
    required this.speed,
    required this.drift,
  });
}

/* ===========================
   GAME STATE
=========================== */

class _GamePageState extends State<GamePage> {
  final List<FallingWord> words = [];
  final Random _random = Random();

  late final Ticker _ticker;
  final TextEditingController _controller = TextEditingController();

  final double inputBarHeight = 60;
  late double gameOverY;

  // Typing
  String typedText = '';
  bool isGameOver = false;

  // Wave system
  int currentWave = 1;
  int wordsDestroyedInWave = 0;
  int wordsRequiredForWave = 3;

  // Score system
  int score = 0;
  int totalTypedCharacters = 0;
  DateTime? typingStartTime;
  int lastTextLength = 0;

  // Timing
  Duration _lastSpawnTime = Duration.zero;

  /* ===========================
     WORD LENGTH CONTROL
  =========================== */

  int get minWordLength => 2 + currentWave; // wave 1 → 3
  int get maxWordLength => 3 + currentWave; // wave 1 → 4

  String _getWordForCurrentWave() {
    final filteredWords = all.where((word) {
      return word.length >= minWordLength &&
          word.length <= maxWordLength;
    }).toList();

    return filteredWords[_random.nextInt(filteredWords.length)];
  }

  /* ===========================
     INIT
  =========================== */

  @override
  void initState() {
    super.initState();

    _ticker = Ticker((elapsed) {
      if (isGameOver) return;

      if (wordsDestroyedInWave < wordsRequiredForWave) {
        if (elapsed - _lastSpawnTime > const Duration(seconds: 2)) {
          _spawnWord();
          _lastSpawnTime = elapsed;
        }
      }

      setState(() {
        for (var word in words) {
          word.y += word.speed;
          word.x += word.drift;

          if (word.y > gameOverY) {
            _gameOver();
            break;
          }
        }
      });
    })..start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _controller.dispose();
    super.dispose();
  }

  /* ===========================
     GAME LOGIC
  =========================== */

  void _spawnWord() {
    final double speedMultiplier = 1 + (currentWave - 1) * 0.2;

    words.add(
      FallingWord(
        text: _getWordForCurrentWave(),
        x: _random.nextDouble() * 250 + 20,
        y: 0,
        speed: (_random.nextDouble() * 1.5 + 0.5) * speedMultiplier,
        drift: _random.nextDouble() * 1.5 - 0.75,
      ),
    );
  }

  void _onWordDestroyed(FallingWord word) {
    wordsDestroyedInWave++;

    final int wordPoints = word.text.length * 10;

    setState(() {
      score += wordPoints;
      totalTypedCharacters += word.text.length;
    });

    if (wordsDestroyedInWave >= wordsRequiredForWave) {
      _nextWave();
    }
  }

  void _nextWave() {
    setState(() {
      currentWave++;
      wordsDestroyedInWave = 0;
      wordsRequiredForWave += 3;
      words.clear();
    });

    _controller.clear();
    _lastSpawnTime = Duration.zero;
  }

  void _gameOver() {
    if (isGameOver) return;

    isGameOver = true;
    _ticker.stop();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Game Over'),
        content: Text('You reached Wave $currentWave'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _restartGame();
            },
            child: const Text('Restart'),
          ),
        ],
      ),
    );
  }

  void _restartGame() {
    setState(() {
      words.clear();
      typedText = '';
      isGameOver = false;
      currentWave = 1;
      wordsDestroyedInWave = 0;
      wordsRequiredForWave = 3;
      score = 0;
      totalTypedCharacters = 0;
      typingStartTime = null;
      lastTextLength = 0;
    });

    _controller.clear();
    _lastSpawnTime = Duration.zero;
    _ticker.start();
  }

  /* ===========================
     INPUT + SCORING
  =========================== */

  void _handleInput(String value) {
    typingStartTime ??= DateTime.now();

    if (value.length < lastTextLength) {
      _deductBackspacePoints();
    }

    lastTextLength = value.length;
    typedText = value;

    _matchTypedText();
  }

  void _deductBackspacePoints() {
    setState(() {
      score -= 5;
      if (score < 0) score = 0;
    });
  }

  void _matchTypedText() {
    final word = _getActiveWord();
    if (word == null) return;

    if (word.text.startsWith(typedText)) {
      if (typedText == word.text) {
        setState(() {
          words.remove(word);
          typedText = '';
        });

        _controller.clear();
        lastTextLength = 0;
        _onWordDestroyed(word);
      }
    } else {
      typedText = '';
      _controller.clear();
      lastTextLength = 0;
    }
  }

  FallingWord? _getActiveWord() {
    if (words.isEmpty) return null;
    words.sort((a, b) => b.y.compareTo(a.y));
    return words.first;
  }

  int get typingSpeedWPM {
    if (typingStartTime == null) return 0;

    final seconds =
        DateTime.now().difference(typingStartTime!).inSeconds;

    if (seconds == 0) return 0;

    return ((totalTypedCharacters / 5) / (seconds / 60)).round();
  }

  /* ===========================
     UI
  =========================== */

  @override
  Widget build(BuildContext context) {
    gameOverY =
        MediaQuery.of(context).size.height - inputBarHeight - 20;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            _buildGameArea(),
            _buildHUD(),
            _buildInputBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildGameArea() {
    return Stack(
      children: words.map((word) {
        return Positioned(
          top: word.y,
          left: word.x,
          child: _buildWord(word),
        );
      }).toList(),
    );
  }

  Widget _buildWord(FallingWord word) {
    final activeWord = _getActiveWord();
    final bool isActive = identical(word, activeWord);

    final int typedLength = isActive
        ? typedText.length.clamp(0, word.text.length)
        : 0;

    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: word.text.substring(0, typedLength),
            style: const TextStyle(
              color: Colors.greenAccent,
              fontSize: 24,
            ),
          ),
          TextSpan(
            text: word.text.substring(typedLength),
            style: TextStyle(
              color: isActive ? Colors.white : Colors.grey,
              fontSize: 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHUD() {
    return Positioned(
      top: 10,
      left: 10,
      child: Text(
        'Wave $currentWave\n'
        'Score: $score\n'
        'Speed: ${typingSpeedWPM} WPM\n'
        'Words: $wordsDestroyedInWave / $wordsRequiredForWave\n'
        'Length: $minWordLength–$maxWordLength',
        style: const TextStyle(fontSize: 16),
      ),
    );
  }

  Widget _buildInputBar() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: inputBarHeight,
        padding: const EdgeInsets.all(12),
        color: Colors.grey.shade900,
        child: TextField(
          controller: _controller,
          autofocus: true,
          onChanged: _handleInput,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: 'Type here...',
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}
