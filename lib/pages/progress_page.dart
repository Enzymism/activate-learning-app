import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../models/course_progress.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  // Color scheme
  static const Color primaryBlue = Color(0xFF02569B);
  static const Color secondaryBlue = Color(0xFF0175C2);
  static const Color accentBlue = Color(0xFF13B9FD);
  static const Color backgroundColor = Color(0xFFF8FAFF);
  
  // Data models
  final List<CourseProgress> _courses = [
    CourseProgress(
      id: '1',
      title: 'Flutter Fundamentals',
      completedLessons: 12,
      totalLessons: 24,
    ),
    CourseProgress(
      id: '2',
      title: 'Dart Programming',
      completedLessons: 8,
      totalLessons: 15,
    ),
    CourseProgress(
      id: '3',
      title: 'Firebase Integration',
      completedLessons: 5,
      totalLessons: 10,
    ),
  ];

  final List<Achievement> _achievements = [
    Achievement(
      id: '1',
      title: 'Fast Learner',
      description: 'Completed 5 lessons in one day',
      isEarned: true,
      icon: '🏆',
    ),
    Achievement(
      id: '2',
      title: 'Perfect Score',
      description: 'Got 100% on a quiz',
      isEarned: false,
      icon: '⭐',
    ),
    Achievement(
      id: '3',
      title: 'Early Bird',
      description: 'Started learning before 8 AM',
      isEarned: true,
      icon: '🌅',
    ),
  ];

  final double _completion = 0.75;
  final int _weeklyGoal = 5;
  final int _completedThisWeek = 3;

  void _navigateBack() {
    if (!mounted) return;
    try {
      final router = GoRouter.of(context);
      if (mounted) router.go('/home');
    } catch (e, stack) {
      debugPrint('Navigation error: $e\n$stack');
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: _navigateBack,
        ),
        title: Text(
          'Your Progress',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        centerTitle: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overall progress
            _buildProgressCard(),
            const SizedBox(height: 24),
            
            // Weekly goal
            _buildWeeklyGoalCard(),
            const SizedBox(height: 24),
            
            // Courses progress
            Text(
              'Your Courses',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            ..._courses.map<Widget>((course) {
              return _buildCourseProgressCard(course);
            }).toList(),
            const SizedBox(height: 24),
            
            // Achievements
            Text(
              'Achievements',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _achievements.map<Widget>((achievement) {
                return _buildAchievementBadge(achievement);
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Overall Progress',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: _completion,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation<Color>(accentBlue),
            minHeight: 12,
            borderRadius: BorderRadius.circular(6),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '${(_completion * 100).toStringAsFixed(0)}% Complete',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: primaryBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyGoalCard() {
    final progress = _completedThisWeek / _weeklyGoal;
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Weekly Goal',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation<Color>(secondaryBlue),
            minHeight: 12,
            borderRadius: BorderRadius.circular(6),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$_completedThisWeek of $_weeklyGoal lessons completed',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
              ),
              Text(
                '${(progress * 100).toStringAsFixed(0)}%',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: secondaryBlue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCourseProgressCard(CourseProgress course) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            course.title,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: course.completedLessons / course.totalLessons,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation<Color>(primaryBlue),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${course.completedLessons}/${course.totalLessons} lessons',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
              Text(
                '${(course.completedLessons / course.totalLessons * 100).toStringAsFixed(0)}%',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: primaryBlue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementBadge(Achievement achievement) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: achievement.isEarned ? primaryBlue.withOpacity(0.1) : Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: achievement.isEarned ? primaryBlue : Colors.grey[300]!,
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            achievement.icon,
            style: GoogleFonts.poppins(
              fontSize: 24,
              color: achievement.isEarned ? primaryBlue : Colors.grey,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            achievement.title,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: achievement.isEarned ? primaryBlue : Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
