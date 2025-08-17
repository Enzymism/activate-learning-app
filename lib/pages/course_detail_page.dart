import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/course_category.dart';
import '../services/enrollment_service.dart';
import '../services/category_service.dart';
import 'my_learning_page.dart';

class CourseDetailPage extends StatefulWidget {
  final String courseId;

  const CourseDetailPage({
    Key? key,
    required this.courseId,
  }) : super(key: key);

  @override
  _CourseDetailPageState createState() => _CourseDetailPageState();
}

class _CourseDetailPageState extends State<CourseDetailPage> with WidgetsBindingObserver {
  CourseCategory? _course;
  bool _isLoading = true;
  bool _isEnrolling = false;
  bool _isEnrolled = false;
  late final CategoryService _categoryService;
  
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _categoryService = Provider.of<CategoryService>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCourse();
    });
  }

  Future<void> _loadCourse() async {
    try {
      final course = await _categoryService.getCourseById(widget.courseId);
      if (mounted) {
        setState(() {
          _course = course;
          _isLoading = false;
          _isEnrolled = Provider.of<EnrollmentService>(context, listen: false)
              .isEnrolled(widget.courseId);
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
      debugPrint('Error loading course: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
          ? _buildLoadingShimmer()
          : CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 250,
                  pinned: true,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => context.pop(),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    background: _course?.imageUrl != null
                        ? CachedNetworkImage(
                            imageUrl: _course!.imageUrl,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Shimmer.fromColors(
                              baseColor: Colors.grey[300]!,
                              highlightColor: Colors.grey[100]!,
                              child: Container(color: Colors.white),
                            ),
                          )
                        : Container(color: Colors.blue),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _course?.title ?? 'Course Title',
                          style: GoogleFonts.poppins(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 20),
                            const SizedBox(width: 4),
                            Text(
                              _course?.rating.toString() ?? '4.5',
                              style: GoogleFonts.poppins(fontSize: 16),
                            ),
                            const SizedBox(width: 16),
                            Icon(Icons.people_outline, size: 20, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(
                              '${_course?.enrolledStudents ?? 0} students',
                              style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'About This Course',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _course?.description ?? 'Course description',
                          style: GoogleFonts.poppins(fontSize: 16, height: 1.5),
                        ),
                        const SizedBox(height: 30),
                        Text(
                          'Course Details',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _buildDetailItem(Icons.timer_outlined, 'Duration', _course?.duration ?? 'N/A'),
                        _buildDetailItem(Icons.school_outlined, 'Level', _course?.level ?? 'Beginner'),
                        _buildDetailItem(Icons.category_outlined, 'Category', _course?.category ?? 'General'),
                        _buildDetailItem(Icons.person_outline, 'Instructor', _course?.instructor ?? 'Unknown'),
                        const SizedBox(height: 30),
                        Text(
                          'Lessons',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ...List.generate(
                          _course?.lessons.length ?? 0,
                          (index) => ListTile(
                            leading: const Icon(Icons.play_circle_outline, color: Colors.blue),
                            title: Text(
                              _course?.lessons[index].title ?? 'Lesson ${index + 1}',
                              style: GoogleFonts.poppins(),
                            ),
                            subtitle: Text(
                              '${_course?.lessons[index].duration} min',
                              style: GoogleFonts.poppins(color: Colors.grey),
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => context.go('/lesson/${_course?.lessons[index].id}'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
      bottomNavigationBar: _buildEnrollButton(),
    );
  }

  Widget _buildDetailItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 24, color: Colors.grey),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              Text(
                value,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEnrollButton() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: _isEnrolling ? null : () => _handleEnrollment(),
        child: _isEnrolling
            ? const CircularProgressIndicator(color: Colors.white)
            : Text(
                _isEnrolled ? 'Go to Course' : 'Enroll Now',
                style: GoogleFonts.poppins(fontSize: 16),
              ),
      ),
    );
  }

  Widget _buildLoadingShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 16/9,
            child: Container(color: Colors.white),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(5, (index) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Container(
                  width: double.infinity,
                  height: 20,
                  color: Colors.white,
                ),
              )),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleEnrollment() async {
    setState(() => _isEnrolling = true);
    
    try {
      final enrollmentService = Provider.of<EnrollmentService>(context, listen: false);
      await enrollmentService.enrollInCourse(context, widget.courseId);
      
      setState(() {
        _isEnrolling = false;
        _isEnrolled = true;
      });
      
      if (_isEnrolled) {
        context.go('/my-learning');
      }
    } catch (e) {
      setState(() => _isEnrolling = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Enrollment failed: ${e.toString()}')),
      );
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
