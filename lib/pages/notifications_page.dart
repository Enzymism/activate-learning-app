import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../models/notification_item.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  static const Color primaryBlue = Color(0xFF02569B);
  static const Color backgroundColor = Color(0xFFF8FAFF);

  late List<NotificationItem> _notifications;

  @override
  void initState() {
    super.initState();
    _notifications = [
      NotificationItem(
        id: '1',
        title: 'New lesson available',
        message: 'Introduction to State Management has been added',
        date: DateTime.now().subtract(const Duration(minutes: 5)),
        icon: '📚',
      ),
      NotificationItem(
        id: '2',
        title: 'Assignment graded',
        message: 'Your Flutter Widgets assignment has been graded - 95%',
        date: DateTime.now().subtract(const Duration(hours: 2)),
        icon: '📝',
      ),
      NotificationItem(
        id: '3',
        title: 'Course reminder',
        message: 'Your next lesson starts in 1 hour',
        date: DateTime.now().subtract(const Duration(days: 1)),
        icon: '🔔',
      ),
      NotificationItem(
        id: '4',
        title: 'New message',
        message: 'You have received a new message from your instructor',
        date: DateTime.now().subtract(const Duration(days: 3)),
        icon: '📨',
      ),
    ];
  }

  void _navigateBack() {
    if (!mounted) return;
    try {
      final router = GoRouter.of(context);
      if (mounted) router.go('/home');
    } catch (e) {
      if (mounted) Navigator.of(context).pop();
    }
  }

  void _markAllAsRead() {
    if (!mounted) return;
    setState(() {
      _notifications = _notifications.map((n) => n.copyWith(isRead: true)).toList();
    });
  }

  void _markAsRead(NotificationItem notification) {
    if (!mounted) return;
    setState(() {
      _notifications = _notifications.map((n) {
        return n.id == notification.id ? n.copyWith(isRead: true) : n;
      }).toList();
    });
  }

  void _dismissNotification(int index) {
    if (!mounted || index < 0 || index >= _notifications.length) return;
    setState(() {
      _notifications.removeAt(index);
    });
  }

  String _formatTime(DateTime date) {
    return DateFormat('MMM d, h:mm a').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: _navigateBack,
        ),
        title: Text(
          'Notifications',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _markAllAsRead,
            child: Text(
              'Mark all read',
              style: GoogleFonts.poppins(
                color: primaryBlue,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      body: _notifications.isEmpty
          ? Center(
              child: Text(
                'No notifications',
                style: GoogleFonts.poppins(color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                final notification = _notifications[index];
                return Dismissible(
                  key: Key(notification.id),
                  background: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.red),
                  ),
                  onDismissed: (_) => _dismissNotification(index),
                  child: GestureDetector(
                    onTap: () => _markAsRead(notification),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                        border: Border.all(
                          color: notification.isRead
                              ? Colors.transparent
                              : primaryBlue.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: ListTile(
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: primaryBlue.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            notification.icon,
                            style: GoogleFonts.poppins(fontSize: 20),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        title: Text(
                          notification.title,
                          style: GoogleFonts.poppins(
                            fontWeight: notification.isRead
                                ? FontWeight.w500
                                : FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notification.message,
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _formatTime(notification.date),
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        trailing: !notification.isRead
                            ? Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: primaryBlue,
                                  shape: BoxShape.circle,
                                ),
                              )
                            : null,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
