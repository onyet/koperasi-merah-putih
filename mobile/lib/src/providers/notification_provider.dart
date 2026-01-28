import 'package:flutter/material.dart';

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final String type;
  final bool isRead;
  final String timestamp;
  final IconData icon;
  final Color color;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.isRead,
    required this.timestamp,
    required this.icon,
    required this.color,
  });

  NotificationItem copyWith({
    String? id,
    String? title,
    String? message,
    String? type,
    bool? isRead,
    String? timestamp,
    IconData? icon,
    Color? color,
  }) {
    return NotificationItem(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      type: type ?? this.type,
      isRead: isRead ?? this.isRead,
      timestamp: timestamp ?? this.timestamp,
      icon: icon ?? this.icon,
      color: color ?? this.color,
    );
  }
}

class NotificationProvider extends ChangeNotifier {
  final List<NotificationItem> _notifications = [
    NotificationItem(
      id: '1',
      title: 'Pembayaran Berhasil',
      message: 'Pembayaran tagihan listrik sebesar Rp 150.000 telah berhasil diproses.',
      type: 'payment',
      isRead: false,
      timestamp: '2025-01-23 10:30:00',
      icon: Icons.payment,
      color: Colors.green,
    ),
    NotificationItem(
      id: '2',
      title: 'Setoran Simpanan',
      message: 'Setoran simpanan pokok bulan Januari telah diterima. Terima kasih atas partisipasi Anda.',
      type: 'savings',
      isRead: false,
      timestamp: '2025-01-22 14:15:00',
      icon: Icons.savings,
      color: Colors.blue,
    ),
    NotificationItem(
      id: '3',
      title: 'Pengumuman Rapat Anggota',
      message: 'Rapat Anggota Tahunan akan dilaksanakan pada tanggal 15 Februari 2025 di Kantor Pusat.',
      type: 'announcement',
      isRead: true,
      timestamp: '2025-01-20 09:00:00',
      icon: Icons.campaign,
      color: Colors.orange,
    ),
    NotificationItem(
      id: '4',
      title: 'Batas Waktu Pembayaran',
      message: 'Pengingat: Simpanan wajib bulan Desember harus dibayar maksimal 5 Januari 2025.',
      type: 'reminder',
      isRead: true,
      timestamp: '2025-01-15 08:00:00',
      icon: Icons.schedule,
      color: Colors.red,
    ),
    NotificationItem(
      id: '5',
      title: 'Bonus SHU',
      message: 'Selamat! Anda berhak menerima bonus SHU sebesar Rp 250.000 untuk tahun 2024.',
      type: 'bonus',
      isRead: true,
      timestamp: '2025-01-10 16:45:00',
      icon: Icons.celebration,
      color: Colors.purple,
    ),
    NotificationItem(
      id: '6',
      title: 'Update Aplikasi',
      message: 'Versi terbaru aplikasi Koperasi Merah Putih sudah tersedia. Update sekarang untuk fitur terbaru.',
      type: 'update',
      isRead: true,
      timestamp: '2025-01-05 11:20:00',
      icon: Icons.system_update,
      color: Colors.teal,
    ),
  ];

  List<NotificationItem> get notifications => _notifications;

  List<NotificationItem> get unreadNotifications =>
      _notifications.where((notification) => !notification.isRead).toList();

  int get unreadCount => unreadNotifications.length;

  List<NotificationItem> getFilteredNotifications(String filter) {
    if (filter == 'Semua') return _notifications;
    if (filter == 'Belum Dibaca') return unreadNotifications;
    if (filter == 'Dibaca') return _notifications.where((notif) => notif.isRead).toList();
    return _notifications.where((notif) => notif.type == filter.toLowerCase()).toList();
  }

  void markAsRead(String notificationId) {
    final index = _notifications.indexWhere((notif) => notif.id == notificationId);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
      notifyListeners();
    }
  }

  void markAllAsRead() {
    for (var i = 0; i < _notifications.length; i++) {
      if (!_notifications[i].isRead) {
        _notifications[i] = _notifications[i].copyWith(isRead: true);
      }
    }
    notifyListeners();
  }

  void addNotification(NotificationItem notification) {
    _notifications.insert(0, notification);
    notifyListeners();
  }

  void removeNotification(String notificationId) {
    _notifications.removeWhere((notif) => notif.id == notificationId);
    notifyListeners();
  }
}