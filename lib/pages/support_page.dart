import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportPage extends StatefulWidget {
  const SupportPage({super.key});

  @override
  State<SupportPage> createState() => _SupportPageState();
}

class _SupportPageState extends State<SupportPage> {
  // Color scheme
  static const Color primaryBlue = Color(0xFF02569B);
  static const Color backgroundColor = Color(0xFFF8FAFF);
  
  final ValueNotifier<bool> _isLoading = ValueNotifier(false);
  final ValueNotifier<String?> _errorMessage = ValueNotifier(null);

  final List<Map<String, String>> _faqs = const [
    {
      'question': 'How do I reset my password?',
      'answer': 'Go to Settings > Account > Change Password to reset your password.'
    },
    {
      'question': 'Where can I find my course progress?',
      'answer': 'Your progress is available in the Progress tab from the main menu.'
    },
    {
      'question': 'How do I contact support?',
      'answer': 'You can email us at support@activatelearning.com or use the chat option below.'
    },
  ];

  @override
  void dispose() {
    _isLoading.dispose();
    _errorMessage.dispose();
    super.dispose();
  }

  void _navigateBack() {
    if (!mounted) return;
    try {
      final router = GoRouter.of(context);
      if (mounted) router.go('/home');
    } catch (e, stack) {
      debugPrint('Navigation error: $e\n$stack');
      if (mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  Future<void> _launchEmail() async {
    if (!mounted) return;
    
    _isLoading.value = true;
    _errorMessage.value = null;
    
    try {
      final Uri emailLaunchUri = Uri(
        scheme: 'mailto',
        path: 'support@activatelearning.com',
        queryParameters: {'subject': 'Activate Learning App Support'},
      );

      if (await canLaunchUrl(emailLaunchUri)) {
        await launchUrl(emailLaunchUri);
      } else if (mounted) {
        _errorMessage.value = 'Could not launch email client';
      }
    } catch (e, stack) {
      debugPrint('Email launch error: $e\n$stack');
      if (mounted) {
        _errorMessage.value = 'Failed to open email';
      }
    } finally {
      if (mounted) {
        _isLoading.value = false;
      }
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
          'Support & Help',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        centerTitle: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: ValueListenableBuilder<bool>(
        valueListenable: _isLoading,
        builder: (context, isLoading, _) {
          return Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Contact Section
                    Text(
                      'Contact Options',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: Colors.grey.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          ListTile(
                            leading: Icon(Icons.email, color: primaryBlue),
                            title: Text(
                              'Email Support',
                              style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                            ),
                            subtitle: Text(
                              'support@activatelearning.com',
                              style: GoogleFonts.poppins(color: Colors.grey),
                            ),
                            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                            onTap: _launchEmail,
                          ),
                          const Divider(height: 1, indent: 72, endIndent: 16),
                          ListTile(
                            leading: Icon(Icons.chat_bubble_outline, color: primaryBlue),
                            title: Text(
                              'Live Chat',
                              style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                            ),
                            subtitle: Text(
                              'Available 9AM-5PM weekdays',
                              style: GoogleFonts.poppins(color: Colors.grey),
                            ),
                            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                            onTap: () {},
                          ),
                          const Divider(height: 1, indent: 72, endIndent: 16),
                          ListTile(
                            leading: Icon(Icons.phone, color: primaryBlue),
                            title: Text(
                              'Call Support',
                              style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                            ),
                            subtitle: Text(
                              '+233 544 932 504',
                              style: GoogleFonts.poppins(color: Colors.grey),
                            ),
                            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    
                    // FAQ Section
                    Text(
                      'Frequently Asked Questions',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._faqs.map((faq) => _buildFaqItem(faq)).toList(),
                    
                    // Help Resources
                    const SizedBox(height: 32),
                    Text(
                      'Help Resources',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: Colors.grey.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          ListTile(
                            leading: Icon(Icons.library_books, color: primaryBlue),
                            title: Text(
                              'User Guide',
                              style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                            ),
                            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                            onTap: () {},
                          ),
                          const Divider(height: 1, indent: 72, endIndent: 16),
                          ListTile(
                            leading: Icon(Icons.video_library, color: primaryBlue),
                            title: Text(
                              'Video Tutorials',
                              style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                            ),
                            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                    ValueListenableBuilder<String?>(
                      valueListenable: _errorMessage,
                      builder: (context, error, _) {
                        if (error != null) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Text(
                              error,
                              style: GoogleFonts.poppins(
                                color: Colors.red,
                              ),
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ],
                ),
              ),
              if (isLoading)
                const Center(
                  child: CircularProgressIndicator(),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFaqItem(Map<String, String> faq) {
    return ExpansionTile(
      tilePadding: const EdgeInsets.symmetric(horizontal: 16),
      title: Text(
        faq['question'] ?? 'Untitled Question',
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w500,
        ),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            faq['answer'] ?? 'No answer provided',
            style: GoogleFonts.poppins(
              color: Colors.grey[600],
            ),
          ),
        ),
      ],
    );
  }
}
