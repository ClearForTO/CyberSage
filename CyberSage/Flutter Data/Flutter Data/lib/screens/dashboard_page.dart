import 'package:flutter/material.dart';
import '../widgets/glass_container.dart';
import '../painters/safety_score_painter.dart';
import '../services/stats_service.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scoreAnimation;
  final StatsService _statsService = StatsService();

  final List<String> dailyTips = [
    "🔒 Never share your passwords with anyone, even close friends!",
    "🎣 If an offer seems too good to be true, it's probably a scam!",
    "📱 Enable two-factor authentication on all your accounts!",
    "🚫 Don't click on suspicious links in messages or emails!",
    "👤 Keep your personal information private on social media!",
    "⚠ Report cyberbullying immediately to a trusted adult!",
    "🔐 Use different passwords for different accounts!",
    "📵 Take regular breaks from screens for better mental health!",
  ];

  late String currentTip;

  @override
  void initState() {
    super.initState();
    currentTip = dailyTips[DateTime.now().day % dailyTips.length];

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _statsService.addListener(_onStatsChanged);
    _setupAnimation();
    _animationController.forward();
  }

  void _setupAnimation() {
    _scoreAnimation = Tween<double>(
      begin: 0,
      end: _statsService.safetyScore.toDouble(),
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));
  }

  void _onStatsChanged() {
    if (mounted) {
      setState(() {
        _animationController.reset();
        _setupAnimation();
        _animationController.forward();
      });
    }
  }

  @override
  void dispose() {
    _statsService.removeListener(_onStatsChanged);
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 30),
          _buildSafetyScoreIndicator(),
          const SizedBox(height: 30),
          _buildActivitySummary(),
          const SizedBox(height: 30),
          _buildDailyTipCard(),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome back,',
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 16,
              ),
            ),
            const Text(
              'CyberWarrior 🛡',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        GlassContainer(
          child: const Padding(
            padding: EdgeInsets.all(12),
            child: Icon(
              Icons.notifications_rounded,
              color: Color(0xFF00FFFF),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSafetyScoreIndicator() {
    return Center(
      child: AnimatedBuilder(
        animation: _scoreAnimation,
        builder: (context, child) {
          return GlassContainer(
            padding: const EdgeInsets.all(30),
            child: Column(
              children: [
                const Text(
                  'SAFETY SCORE',
                  style: TextStyle(
                    color: Color(0xFF00FFFF),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: 200,
                  height: 200,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomPaint(
                        size: const Size(200, 200),
                        painter: SafetyScorePainter(
                          score: _scoreAnimation.value,
                          maxScore: 100,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${_scoreAnimation.value.toInt()}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 56,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            _getScoreLabel(_scoreAnimation.value.toInt()),
                            style: TextStyle(
                              color: _getScoreColor(_scoreAnimation.value.toInt()),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Complete training & detox to improve!',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _getScoreLabel(int score) {
    if (score >= 80) return 'EXCELLENT';
    if (score >= 60) return 'GOOD';
    if (score >= 40) return 'MODERATE';
    return 'BEGINNER';
  }

  Color _getScoreColor(int score) {
    if (score >= 80) return const Color(0xFF00FF88);
    if (score >= 60) return const Color(0xFF00FFFF);
    if (score >= 40) return const Color(0xFFFFAA00);
    return const Color(0xFFFF4444);
  }

  Widget _buildActivitySummary() {
    return GlassContainer(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF8B5CF6).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.insights_rounded,
                  color: Color(0xFF8B5CF6),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Your Activity',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _ActivityItem(
                  icon: Icons.school_rounded,
                  value: '${_statsService.trainingSessionsCompleted}',
                  label: 'Training Sessions',
                  color: const Color(0xFF8B5CF6),
                ),
              ),
              Container(
                width: 1,
                height: 50,
                color: Colors.white24,
              ),
              Expanded(
                child: _ActivityItem(
                  icon: Icons.park_rounded,
                  value: '${_statsService.detoxMinutesCompleted}',
                  label: 'Detox Minutes',
                  color: const Color(0xFF00FF88),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDailyTipCard() {
    return GlassContainer(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFAA00).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.lightbulb_rounded,
                  color: Color(0xFFFFAA00),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Daily Safety Tip',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            currentTip,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 16,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _ActivityItem({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white.withOpacity(0.6),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class AnimatedBuilder extends AnimatedWidget {
  final Widget Function(BuildContext context, Widget? child) builder;
  final Widget? child;

  const AnimatedBuilder({
    super.key,
    required Animation<double> animation,
    required this.builder,
    this.child,
  }) : super(listenable: animation);

  @override
  Widget build(BuildContext context) {
    return builder(context, child);
  }
}