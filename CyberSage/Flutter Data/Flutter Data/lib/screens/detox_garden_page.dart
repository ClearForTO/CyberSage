import 'package:flutter/material.dart';
import '../widgets/glass_container.dart';
import '../services/stats_service.dart';

class DetoxGardenPage extends StatefulWidget {
  const DetoxGardenPage({super.key});

  @override
  State<DetoxGardenPage> createState() => _DetoxGardenPageState();
}

class _DetoxGardenPageState extends State<DetoxGardenPage>
    with SingleTickerProviderStateMixin {
  double offlineMinutes = 15;
  bool isTimerRunning = false;
  int remainingSeconds = 0;
  int totalSecondsSet = 0;
  late AnimationController _treeController;
  final StatsService _statsService = StatsService();

  @override
  void initState() {
    super.initState();
    _treeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    _treeController.dispose();
    super.dispose();
  }

  void _startTimer() {
    setState(() {
      isTimerRunning = true;
      remainingSeconds = (offlineMinutes * 60).toInt();
      totalSecondsSet = remainingSeconds;
    });
    _countdown();
  }

  void _countdown() async {
    while (remainingSeconds > 0 && isTimerRunning) {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted && isTimerRunning) {
        setState(() {
          remainingSeconds--;
        });
      }
    }
    if (mounted && remainingSeconds == 0 && isTimerRunning) {
      _completeSession();
    }
  }

  void _stopTimer() {
    // Calculate minutes completed before stopping
    final secondsCompleted = totalSecondsSet - remainingSeconds;
    final minutesCompleted = (secondsCompleted / 60).floor();
    
    if (minutesCompleted > 0) {
      _statsService.recordDetoxSession(minutesCompleted);
      _showPartialCompletionDialog(minutesCompleted);
    }
    
    setState(() {
      isTimerRunning = false;
    });
  }

  void _completeSession() {
    final minutesCompleted = offlineMinutes.toInt();
    _statsService.recordDetoxSession(minutesCompleted);
    _showCompletionDialog(minutesCompleted);
  }

  void _showCompletionDialog(int minutes) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A3E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: const [
            Icon(Icons.celebration, color: Color(0xFFFFAA00)),
            SizedBox(width: 12),
            Text(
              'Congratulations!',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your tree has grown! You completed your digital detox session. 🌳',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF00FF88).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.add_circle, color: Color(0xFF00FF88), size: 20),
                  const SizedBox(width: 8),
                  Text(
                    '+$minutes minutes added to stats!',
                    style: const TextStyle(
                      color: Color(0xFF00FF88),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                isTimerRunning = false;
              });
            },
            child: const Text(
              'Awesome!',
              style: TextStyle(color: Color(0xFF00FFFF)),
            ),
          ),
        ],
      ),
    );
  }

  void _showPartialCompletionDialog(int minutes) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A3E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: const [
            Icon(Icons.pause_circle, color: Color(0xFFFFAA00)),
            SizedBox(width: 12),
            Text(
              'Session Stopped',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'You stopped early, but we saved your progress!',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF00FFFF).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.add_circle, color: Color(0xFF00FFFF), size: 20),
                  const SizedBox(width: 8),
                  Text(
                    '+$minutes minutes added to stats!',
                    style: const TextStyle(
                      color: Color(0xFF00FFFF),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'OK',
              style: TextStyle(color: Color(0xFF00FFFF)),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(int seconds) {
    final mins = seconds ~/ 60;
    final secs = seconds % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  double get treeScale {
    if (!isTimerRunning) return 0.5 + (offlineMinutes / 120);
    final totalSeconds = offlineMinutes * 60;
    final elapsed = totalSeconds - remainingSeconds;
    return 0.5 + (elapsed / totalSeconds) * 0.5 + (offlineMinutes / 120);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildHeader(),
          const SizedBox(height: 20),
          _buildTotalStats(),
          const SizedBox(height: 20),
          _buildTreeContainer(),
          const SizedBox(height: 20),
          if (!isTimerRunning) _buildTimeSelector() else _buildTimerDisplay(),
          const SizedBox(height: 20),
          _buildActionButton(),
          const SizedBox(height: 16),
          _buildBenefitsCard(),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: const [
        Text(
          'Detox Garden 🌿',
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Grow your tree by taking a break from screens',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white54,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildTotalStats() {
    return GlassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(
            icon: Icons.timer,
            value: '${_statsService.detoxMinutesCompleted}',
            label: 'Total Minutes',
            color: const Color(0xFF00FF88),
          ),
          Container(width: 1, height: 30, color: Colors.white24),
          _StatItem(
            icon: Icons.eco,
            value: '${_statsService.detoxSessionsCompleted}',
            label: 'Sessions',
            color: const Color(0xFF00FFFF),
          ),
        ],
      ),
    );
  }

  Widget _buildTreeContainer() {
    return GlassContainer(
      padding: const EdgeInsets.all(30),
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOutBack,
            child: Transform.scale(
              scale: treeScale,
              child: _buildTree(),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            isTimerRunning ? 'Growing...' : 'Ready to grow!',
            style: TextStyle(
              color: isTimerRunning
                  ? const Color(0xFF00FF88)
                  : Colors.white54,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTree() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00FF88).withOpacity(0.3),
                blurRadius: 50,
                spreadRadius: 20,
              ),
            ],
          ),
        ),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF00FF88),
              Color(0xFF00FFFF),
            ],
          ).createShader(bounds),
          child: const Icon(
            Icons.park_rounded,
            size: 120,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildTimeSelector() {
    return GlassContainer(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Text(
            'Set Offline Time',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.timer, color: Color(0xFF00FFFF)),
              const SizedBox(width: 12),
              Text(
                '${offlineMinutes.toInt()} minutes',
                style: const TextStyle(
                  color: Color(0xFF00FFFF),
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: const Color(0xFF00FFFF),
              inactiveTrackColor: Colors.white24,
              thumbColor: const Color(0xFF00FFFF),
              overlayColor: const Color(0xFF00FFFF).withOpacity(0.2),
              trackHeight: 8,
              thumbShape: const RoundSliderThumbShape(
                enabledThumbRadius: 14,
              ),
            ),
            child: Slider(
              value: offlineMinutes,
              min: 1, // Changed to 1 for testing
              max: 60,
              divisions: 59,
              onChanged: (value) {
                setState(() {
                  offlineMinutes = value;
                });
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '1 min',
                style: TextStyle(color: Colors.white.withOpacity(0.5)),
              ),
              Text(
                '60 min',
                style: TextStyle(color: Colors.white.withOpacity(0.5)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimerDisplay() {
    return GlassContainer(
      padding: const EdgeInsets.all(30),
      child: Column(
        children: [
          const Text(
            'Time Remaining',
            style: TextStyle(
              color: Colors.white54,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            _formatTime(remainingSeconds),
            style: const TextStyle(
              color: Color(0xFF00FFFF),
              fontSize: 56,
              fontWeight: FontWeight.bold,
              letterSpacing: 4,
            ),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: 1 - (remainingSeconds / (offlineMinutes * 60)),
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation(Color(0xFF00FF88)),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: (isTimerRunning ? Colors.red : const Color(0xFF00FF88))
                .withOpacity(0.4),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: isTimerRunning ? _stopTimer : _startTimer,
        icon: Icon(isTimerRunning ? Icons.stop : Icons.play_arrow),
        label: Text(isTimerRunning ? 'Stop Session' : 'Start Growing'),
        style: ElevatedButton.styleFrom(
          backgroundColor: isTimerRunning ? Colors.red : const Color(0xFF00FF88),
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 18),
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }

  Widget _buildBenefitsCard() {
    return GlassContainer(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.spa, color: Color(0xFF00FF88)),
              SizedBox(width: 12),
              Text(
                'Benefits of Digital Detox',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const _BenefitItem(icon: Icons.psychology, text: 'Improved focus & concentration'),
          const _BenefitItem(icon: Icons.favorite, text: 'Better mental health'),
          const _BenefitItem(icon: Icons.nights_stay, text: 'Improved sleep quality'),
          const _BenefitItem(icon: Icons.people, text: 'Stronger real-world connections'),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatItem({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 10,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _BenefitItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _BenefitItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF00FFFF), size: 20),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}