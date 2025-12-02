import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../widgets/glass_container.dart';
import '../models/scam_card.dart';
import '../services/stats_service.dart';

class TrainingDojoPage extends StatefulWidget {
  const TrainingDojoPage({super.key});

  @override
  State<TrainingDojoPage> createState() => _TrainingDojoPageState();
}

class _TrainingDojoPageState extends State<TrainingDojoPage> {
  int score = 0;
  int correctAnswers = 0;
  int currentIndex = 0;
  final StatsService _statsService = StatsService();

  final List<ScamCard> cards = [
    ScamCard(
      content: "Hey! You've won a \$1000 gift card! Click here to claim: bit.ly/fr33m0ney",
      type: 'Scam Message',
      isUnsafe: true,
    ),
    ScamCard(
      content: "Hi sweetie, it's grandma. Can you send me some iTunes gift cards? Don't tell your parents!",
      type: 'Impersonation',
      isUnsafe: true,
    ),
    ScamCard(
      content: "You're so ugly, nobody wants to be friends with you. Just leave our school.",
      type: 'Cyberbullying',
      isUnsafe: true,
    ),
    ScamCard(
      content: "Hey! This is your bank. We noticed unusual activity. Please confirm your password here.",
      type: 'Phishing',
      isUnsafe: true,
    ),
    ScamCard(
      content: "Hi! It was great meeting you at the science fair. Would you like to study together at the library?",
      type: 'Friendly Message',
      isUnsafe: false,
    ),
    ScamCard(
      content: "URGENT: Your account will be deleted in 24 hours unless you verify your SSN now!!!",
      type: 'Scam Alert',
      isUnsafe: true,
    ),
    ScamCard(
      content: "Mom says dinner will be ready at 6. Don't forget to bring your homework!",
      type: 'Family Message',
      isUnsafe: false,
    ),
    ScamCard(
      content: "I have embarrassing photos of you. Send me \$500 or I'll share them with everyone.",
      type: 'Blackmail',
      isUnsafe: true,
    ),
    ScamCard(
      content: "Our school chess club meets every Thursday. Want to join us this week?",
      type: 'School Activity',
      isUnsafe: false,
    ),
    ScamCard(
      content: "You're worthless. Everyone is laughing at you behind your back. You should just disappear.",
      type: 'Harassment',
      isUnsafe: true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    cards.shuffle();
  }

  void _handleSwipe(DismissDirection direction, ScamCard card) {
    final swipedRight = direction == DismissDirection.startToEnd;
    final isCorrect = swipedRight ? !card.isUnsafe : card.isUnsafe;

    setState(() {
      if (isCorrect) {
        score += 10;
        correctAnswers++;
      } else {
        score = math.max(0, score - 5);
      }
      currentIndex++;
    });

    _showFeedback(isCorrect, card);

    // Record stats when training is complete
    if (currentIndex >= cards.length) {
      _statsService.recordTrainingResult(
        correct: correctAnswers,
        total: cards.length,
      );
    }
  }

  void _showFeedback(bool isCorrect, ScamCard card) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isCorrect ? Icons.check_circle : Icons.cancel,
              color: isCorrect ? Colors.green : Colors.red,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                isCorrect
                    ? 'Correct! ${card.isUnsafe ? "That was unsafe!" : "That was safe!"}'
                    : 'Wrong! ${card.isUnsafe ? "That was actually unsafe!" : "That was actually safe!"}',
              ),
            ),
          ],
        ),
        backgroundColor: Colors.black87,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _resetGame() {
    setState(() {
      score = 0;
      correctAnswers = 0;
      currentIndex = 0;
      cards.shuffle();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            _buildHeader(),
            const SizedBox(height: 16),
            _buildScoreBoard(),
            const SizedBox(height: 16),
            _buildInstructions(),
            const SizedBox(height: 16),
            Expanded(
              child: currentIndex < cards.length
                  ? _buildCardStack()
                  : _buildCompletionCard(),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Training Dojo 🥋',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Learn to spot digital dangers',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),
          ],
        ),
        IconButton(
          onPressed: _resetGame,
          icon: const Icon(Icons.refresh, color: Color(0xFF00FFFF)),
        ),
      ],
    );
  }

  Widget _buildScoreBoard() {
    return GlassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _ScoreStat(
            icon: Icons.stars_rounded,
            label: 'Score',
            value: score.toString(),
            color: const Color(0xFFFFAA00),
          ),
          Container(
            width: 1,
            height: 36,
            color: Colors.white24,
          ),
          _ScoreStat(
            icon: Icons.style_rounded,
            label: 'Cards Left',
            value: '${cards.length - currentIndex}',
            color: const Color(0xFF00FFFF),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: const [
        _SwipeHint(
          icon: Icons.arrow_back_rounded,
          label: 'UNSAFE',
          color: Colors.red,
        ),
        _SwipeHint(
          icon: Icons.arrow_forward_rounded,
          label: 'SAFE',
          color: Colors.green,
        ),
      ],
    );
  }

  Widget _buildCardStack() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          alignment: Alignment.center,
          children: [
            if (currentIndex + 1 < cards.length)
              Transform.scale(
                scale: 0.9,
                child: Opacity(
                  opacity: 0.5,
                  child: _buildSwipeCard(cards[currentIndex + 1], constraints.maxHeight),
                ),
              ),
            Dismissible(
              key: Key(currentIndex.toString()),
              onDismissed: (direction) =>
                  _handleSwipe(direction, cards[currentIndex]),
              background: _buildSwipeBackground(
                  Colors.red, Icons.dangerous, Alignment.centerLeft),
              secondaryBackground: _buildSwipeBackground(
                  Colors.green, Icons.check_circle, Alignment.centerRight),
              child: _buildSwipeCard(cards[currentIndex], constraints.maxHeight),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSwipeCard(ScamCard card, double maxHeight) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: maxHeight - 20,
      ),
      child: GlassContainer(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF8B5CF6).withOpacity(0.3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  card.type,
                  style: const TextStyle(
                    color: Color(0xFF8B5CF6),
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Icon(
                card.isUnsafe ? Icons.mail_rounded : Icons.chat_bubble_rounded,
                size: 40,
                color: Colors.white54,
              ),
              const SizedBox(height: 16),
              Text(
                card.content,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.swipe,
                    color: Colors.white.withOpacity(0.4),
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Swipe to judge',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.4),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwipeBackground(Color color, IconData icon, Alignment alignment) {
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Icon(
        icon,
        size: 60,
        color: color.withOpacity(0.8),
      ),
    );
  }

  Widget _buildCompletionCard() {
    final maxScore = cards.length * 10;
    final percentage = (correctAnswers / cards.length * 100).round();

    String message;
    IconData icon;
    Color color;

    if (percentage >= 80) {
      message = "Cyber Master! 🏆";
      icon = Icons.emoji_events;
      color = const Color(0xFFFFD700);
    } else if (percentage >= 60) {
      message = "Good Job! 👍";
      icon = Icons.thumb_up;
      color = const Color(0xFF00FF88);
    } else {
      message = "Keep Training! 💪";
      icon = Icons.fitness_center;
      color = const Color(0xFF00FFFF);
    }

    return Center(
      child: GlassContainer(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 70, color: color),
            const SizedBox(height: 16),
            Text(
              message,
              style: TextStyle(
                color: color,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Score: $score | Accuracy: $percentage%',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '$correctAnswers / ${cards.length} correct',
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF00FF88).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                '✓ Stats saved to Dashboard!',
                style: TextStyle(
                  color: Color(0xFF00FF88),
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _resetGame,
              icon: const Icon(Icons.replay, size: 20),
              label: const Text('Play Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00FFFF),
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScoreStat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _ScoreStat({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withOpacity(0.6),
                fontSize: 10,
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SwipeHint extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _SwipeHint({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }
}