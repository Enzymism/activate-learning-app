import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:activate_learning_app/models/course_category.dart';
import 'package:activate_learning_app/pages/course_detail_page.dart';

class CourseDetailBottomSheet extends StatelessWidget {
  final CourseCategory course;

  const CourseDetailBottomSheet({
    super.key, 
    required this.course
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.7,
      maxChildSize: 0.9,
      snap: true,
      builder: (context, scrollController) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                course.title,
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    course.rating.toString(),
                    style: GoogleFonts.poppins(fontSize: 14),
                  ),
                  const SizedBox(width: 16),
                  const Icon(Icons.people_outline, size: 20, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    '${course.enrolledStudents} students',
                    style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course.description,
                        style: GoogleFonts.poppins(fontSize: 16, height: 1.5),
                      ),
                      const SizedBox(height: 20),
                      _buildCourseDetails(course),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          try {
                            GoRouter.of(context).go('/course/${course.id}');
                          } catch (e) {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => CourseDetailPage(courseId: course.id),
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                          backgroundColor: const Color(0xFF2196F3),
                        ),
                        child: Text(
                          'View Full Course',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCourseDetails(CourseCategory course) {
    return Column(
      children: [
        _buildDetailItem(Icons.timer_outlined, 'Duration', course.duration),
        _buildDetailItem(Icons.school_outlined, 'Level', course.level),
        _buildDetailItem(Icons.category_outlined, 'Category', course.category),
        _buildDetailItem(Icons.person_outline, 'Instructor', course.instructor),
      ],
    );
  }

  Widget _buildDetailItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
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
          ),
        ],
      ),
    );
  }
}
