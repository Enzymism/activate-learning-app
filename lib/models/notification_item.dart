class NotificationItem {
  final String id;
  final String title;
  final String message;
  final DateTime date;
  bool isRead;
  final String icon;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.date,
    this.isRead = false,
    required this.icon,
  });

  NotificationItem copyWith({
    bool? isRead,
  }) {
    return NotificationItem(
      id: id,
      title: title,
      message: message,
      date: date,
      isRead: isRead ?? this.isRead,
      icon: icon,
    );
  }
}
