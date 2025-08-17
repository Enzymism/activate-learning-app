import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // Color scheme - marked final since these won't change
  static const Color primaryBlue = Color(0xFF02569B);
  static const Color backgroundColor = Color(0xFFF8FAFF);
  
  // Settings state - marked late final since initialized in initState
  late final ValueNotifier<bool> _notificationsEnabled;
  late final ValueNotifier<bool> _darkModeEnabled;
  late final ValueNotifier<bool> _autoPlayVideos;

  @override
  void initState() {
    super.initState();
    _notificationsEnabled = ValueNotifier(true);
    _darkModeEnabled = ValueNotifier(false);
    _autoPlayVideos = ValueNotifier(false);
  }

  @override
  void dispose() {
    _notificationsEnabled.dispose();
    _darkModeEnabled.dispose();
    _autoPlayVideos.dispose();
    super.dispose();
  }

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

  void _showLogoutConfirmation() {
    if (!mounted) return;
    
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Log Out',
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
          ),
          content: Text(
            'Are you sure you want to log out?',
            style: GoogleFonts.poppins(),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: GoogleFonts.poppins(color: primaryBlue),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Add logout logic here
              },
              child: Text(
                'Log Out',
                style: GoogleFonts.poppins(
                  color: Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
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
          'Settings',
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
            // Account Section
            Text(
              'Account',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            _buildSettingsCard(
              children: [
                _buildSettingsItem(
                  icon: Icons.person_outline,
                  title: 'Profile Information',
                  onTap: () {},
                ),
                _buildDivider(),
                _buildSettingsItem(
                  icon: Icons.lock_outline,
                  title: 'Change Password',
                  onTap: () {},
                ),
                _buildDivider(),
                _buildSettingsItem(
                  icon: Icons.logout,
                  title: 'Log Out',
                  isDestructive: true,
                  onTap: _showLogoutConfirmation,
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Preferences Section
            Text(
              'Preferences',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            _buildSettingsCard(
              children: [
                _buildToggleItem(
                  icon: Icons.notifications_none,
                  title: 'Notifications',
                  value: _notificationsEnabled,
                ),
                _buildDivider(),
                _buildToggleItem(
                  icon: Icons.dark_mode_outlined,
                  title: 'Dark Mode',
                  value: _darkModeEnabled,
                ),
                _buildDivider(),
                _buildToggleItem(
                  icon: Icons.play_circle_outline,
                  title: 'Auto-play Videos',
                  value: _autoPlayVideos,
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // App Section
            Text(
              'App',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            _buildSettingsCard(
              children: [
                ListTile(
                  leading: const Icon(Icons.help_outline),
                  title: Text('Support', style: GoogleFonts.poppins()),
                  onTap: () => context.go('/support'),
                ),
                _buildDivider(),
                _buildSettingsItem(
                  icon: Icons.description_outlined,
                  title: 'Terms of Service',
                  onTap: () {},
                ),
                _buildDivider(),
                _buildSettingsItem(
                  icon: Icons.security_outlined,
                  title: 'Privacy Policy',
                  onTap: () {},
                ),
                _buildDivider(),
                _buildSettingsItem(
                  icon: Icons.info_outline,
                  title: 'About App',
                  trailing: Text(
                    'v1.0.0',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  onTap: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsCard({required List<Widget> children}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: Colors.grey.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    Widget? trailing,
    bool isDestructive = false,
    required VoidCallback onTap,
  }) {
    return ListTile(
      key: ValueKey(title),
      leading: Icon(
        icon,
        color: isDestructive ? Colors.red : primaryBlue,
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w500,
          color: isDestructive ? Colors.red : Colors.black87,
        ),
      ),
      trailing: trailing ?? const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      minLeadingWidth: 24,
    );
  }

  Widget _buildToggleItem({
    required IconData icon,
    required String title,
    required ValueNotifier<bool> value,
  }) {
    return ValueListenableBuilder<bool>(
      valueListenable: value,
      builder: (context, currentValue, _) {
        return ListTile(
          key: ValueKey(title),
          leading: Icon(icon, color: primaryBlue),
          title: Text(
            title,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          trailing: Switch.adaptive(
            value: currentValue,
            onChanged: (newValue) => value.value = newValue,
            activeColor: primaryBlue,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          minLeadingWidth: 24,
        );
      },
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      indent: 56,
      endIndent: 16,
      color: Colors.black12,
    );
  }
}
