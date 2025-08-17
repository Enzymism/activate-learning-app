import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Flutter blue color palette
  static const Color primaryBlue = Color(0xFF02569B);
  static const Color secondaryBlue = Color(0xFF0175C2);
  static const Color accentBlue = Color(0xFF13B9FD);
  static const Color backgroundColor = Color(0xFFF8FAFF);
  static const Color cardColor = Colors.white;
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);

  // Mock user data
  final Map<String, dynamic> userData = {
    'name': 'Mohammed Awwal Mensah',
    'email': 'enzymism@gmail.com',
    'joinDate': 'Member since June 2022',
    'coursesCompleted': 12,
    'hoursLearned': 45,
    'achievements': 8,
  };

  final List<Map<String, dynamic>> menuItems = [
    {'icon': Icons.person_outline, 'title': 'Edit Profile'},
    {'icon': Icons.notifications_outlined, 'title': 'Notifications'},
    {'icon': Icons.settings_outlined, 'title': 'Settings'},
    {'icon': Icons.help_outline, 'title': 'Help & Support'},
    {'icon': Icons.logout, 'title': 'Logout', 'isDestructive': true},
  ];

  void _navigateBack() {
    if (!mounted) return;
    
    void navigate() {
      try {
        final router = GoRouter.maybeOf(context);
        if (router != null) {
          if (mounted) router.go('/home');
        } else if (mounted) {
          Navigator.maybeOf(context)?.pop();
        }
      } catch (e, stackTrace) {
        debugPrint('Navigation error: $e');
        debugPrint('Stack trace: $stackTrace');
        if (mounted) {
          Navigator.maybeOf(context)?.pop();
        }
      }
    }
    
    // Ensure navigation happens after the current build phase
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) navigate();
    });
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
          'My Profile',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: textPrimary,
          ),
        ),
        centerTitle: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: primaryBlue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            _buildProfileHeader(),
            const SizedBox(height: 24),
            
            // Stats Cards
            _buildStatsRow(),
            const SizedBox(height: 24),
            
            // Menu Items
            _buildMenuItems(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: accentBlue.withOpacity(0.2),
              shape: BoxShape.circle,
              border: Border.all(color: accentBlue, width: 2),
            ),
            child: Center(
              child: Text(
                userData['name'][0],
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: primaryBlue,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userData['name'],
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  userData['email'],
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: textSecondary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  userData['joinDate'],
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: textSecondary.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: primaryBlue, size: 22),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        _buildStatCard('Courses', '${userData['coursesCompleted']}'),
        const SizedBox(width: 12),
        _buildStatCard('Hours', '${userData['hoursLearned']}+'),
        const SizedBox(width: 12),
        _buildStatCard('Achievements', '${userData['achievements']}'),
      ],
    );
  }

  Widget _buildStatCard(String title, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: cardColor,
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
          children: [
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primaryBlue,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _performLogout() async {
    if (!mounted) return;
    
    try {
      // Show loading indicator
      final overlay = OverlayEntry(
        builder: (context) => const Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(primaryBlue),
          ),
        ),
      );
      
      Overlay.of(context).insert(overlay);
      
      // Simulate logout process
      await Future.delayed(const Duration(seconds: 1));
      
      if (!mounted) return;
      overlay.remove();
      
      // Navigate to login page after successful logout
      _navigateToLogin();
    } catch (e, stackTrace) {
      debugPrint('Logout error: $e');
      debugPrint('Stack trace: $stackTrace');
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Failed to logout. Please try again.'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }
    }
  }
  
  void _navigateToLogin() {
    if (!mounted) return;
    
    try {
      final router = GoRouter.maybeOf(context);
      if (router != null) {
        router.go('/login');
      } else if (mounted) {
        Navigator.pushReplacementNamed(context, '/login');
      }
    } catch (e, stackTrace) {
      debugPrint('Navigation error: $e');
      debugPrint('Stack trace: $stackTrace');
      if (mounted) {
        Navigator.maybeOf(context)?.pushNamedAndRemoveUntil('/login', (route) => false);
      }
    }
  }

  Widget _buildMenuItems() {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: menuItems.length,
        separatorBuilder: (context, index) => const Divider(height: 1, indent: 16, endIndent: 16),
        itemBuilder: (context, index) {
          final item = menuItems[index];
          final isDestructive = item['isDestructive'] == true;
          
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isDestructive 
                  ? Colors.red.withOpacity(0.1)
                  : primaryBlue.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                item['icon'],
                color: isDestructive ? Colors.red : primaryBlue,
                size: 20,
              ),
            ),
            title: Text(
              item['title'],
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: isDestructive ? Colors.red : textPrimary,
              ),
            ),
            trailing: Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: isDestructive ? Colors.red : Colors.grey[400],
            ),
            onTap: () {
              if (isDestructive) {
                _showLogoutConfirmation();
              } else {
                _handleMenuItemTap(item['title']);
              }
            },
          );
        },
      ),
    );
  }
  
  void _handleMenuItemTap(String title) {
    if (!mounted) return;
    
    switch (title) {
      case 'Edit Profile':
        _navigateToEditProfile();
        break;
      case 'Notifications':
        _navigateToNotifications();
        break;
      case 'Settings':
        context.go('/settings');
        break;
      case 'Help & Support':
        _navigateToHelpSupport();
        break;
    }
  }
  
  void _navigateToEditProfile() {
    // Implement navigation to edit profile
    debugPrint('Navigate to edit profile');
  }
  
  void _navigateToNotifications() {
    // Implement navigation to notifications
    debugPrint('Navigate to notifications');
  }
  
  void _navigateToHelpSupport() {
    // Implement navigation to help & support
    debugPrint('Navigate to help & support');
  }

  Future<void> _showLogoutConfirmation() async {
    if (!mounted) return;
    
    final shouldLogout = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Logout',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: textPrimary,
            ),
          ),
          content: Text(
            'Are you sure you want to logout?',
            style: GoogleFonts.poppins(
              color: textSecondary,
            ),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(
                'Cancel',
                style: GoogleFonts.poppins(
                  color: textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: Text(
                'Logout',
                style: GoogleFonts.poppins(
                  color: Colors.red,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (shouldLogout == true && mounted) {
      _performLogout();
    }
  }
}
