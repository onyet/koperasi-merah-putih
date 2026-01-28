// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  static const routeName = '/notifications';

  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Sample notification data
  final List<Map<String, dynamic>> _notifications = [
    {
      'id': '1',
      'title': 'Pembayaran Berhasil',
      'message': 'Pembayaran tagihan listrik sebesar Rp 150.000 telah berhasil diproses.',
      'type': 'payment',
      'isRead': false,
      'timestamp': '2025-01-23 10:30:00',
      'icon': Icons.payment,
      'color': Colors.green,
    },
    {
      'id': '2',
      'title': 'Setoran Simpanan',
      'message': 'Setoran simpanan pokok bulan Januari telah diterima. Terima kasih atas partisipasi Anda.',
      'type': 'savings',
      'isRead': false,
      'timestamp': '2025-01-22 14:15:00',
      'icon': Icons.savings,
      'color': Colors.blue,
    },
    {
      'id': '3',
      'title': 'Pengumuman Rapat Anggota',
      'message': 'Rapat Anggota Tahunan akan dilaksanakan pada tanggal 15 Februari 2025 di Kantor Pusat.',
      'type': 'announcement',
      'isRead': true,
      'timestamp': '2025-01-20 09:00:00',
      'icon': Icons.campaign,
      'color': Colors.orange,
    },
    {
      'id': '4',
      'title': 'Batas Waktu Pembayaran',
      'message': 'Pengingat: Simpanan wajib bulan Desember harus dibayar maksimal 5 Januari 2025.',
      'type': 'reminder',
      'isRead': true,
      'timestamp': '2025-01-15 08:00:00',
      'icon': Icons.schedule,
      'color': Colors.red,
    },
    {
      'id': '5',
      'title': 'Bonus SHU',
      'message': 'Selamat! Anda berhak menerima bonus SHU sebesar Rp 250.000 untuk tahun 2024.',
      'type': 'bonus',
      'isRead': true,
      'timestamp': '2025-01-10 16:45:00',
      'icon': Icons.celebration,
      'color': Colors.purple,
    },
    {
      'id': '6',
      'title': 'Update Aplikasi',
      'message': 'Versi terbaru aplikasi Koperasi Merah Putih sudah tersedia. Update sekarang untuk fitur terbaru.',
      'type': 'update',
      'isRead': true,
      'timestamp': '2025-01-05 11:20:00',
      'icon': Icons.system_update,
      'color': Colors.teal,
    },
  ];

  String _selectedFilter = 'Semua';

  @override
  Widget build(BuildContext context) {
    // Filter notifications based on selected filter
    final filteredNotifications = _selectedFilter == 'Semua'
        ? _notifications
        : _notifications.where((notif) {
            if (_selectedFilter == 'Belum Dibaca') return !notif['isRead'];
            if (_selectedFilter == 'Dibaca') return notif['isRead'];
            return notif['type'] == _selectedFilter.toLowerCase();
          }).toList();

    final unreadCount = _notifications.where((notif) => !notif['isRead']).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifikasi'),
        elevation: 1,
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllAsRead,
              child: const Text('Tandai Semua Dibaca', style: TextStyle(color: Colors.white)),
            ),
        ],
      ),
      body: Column(
        children: [
          // Filter tabs
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('Semua'),
                  const SizedBox(width: 8),
                  _buildFilterChip('Belum Dibaca'),
                  const SizedBox(width: 8),
                  _buildFilterChip('Dibaca'),
                  const SizedBox(width: 8),
                  _buildFilterChip('Pembayaran'),
                  const SizedBox(width: 8),
                  _buildFilterChip('Pengumuman'),
                ],
              ),
            ),
          ),

          // Notification list
          Expanded(
            child: filteredNotifications.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredNotifications.length,
                    itemBuilder: (context, index) {
                      final notification = filteredNotifications[index];
                      return _buildNotificationCard(notification);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilter == label;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedFilter = label;
        });
      },
      backgroundColor: Colors.grey.shade100,
      selectedColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
      checkmarkColor: Theme.of(context).colorScheme.primary,
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none,
            size: 64,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          Text(
            'Tidak ada notifikasi',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Notifikasi akan muncul di sini',
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard(Map<String, dynamic> notification) {
    final isRead = notification['isRead'] as bool;
    final icon = notification['icon'] as IconData;
    final color = notification['color'] as Color;
    final timestamp = notification['timestamp'] as String;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: isRead ? 1 : 3,
      child: InkWell(
        onTap: () => _markAsRead(notification['id']),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            notification['title'],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: isRead ? FontWeight.w600 : FontWeight.w800,
                              color: isRead ? Colors.grey.shade700 : Colors.black,
                            ),
                          ),
                        ),
                        if (!isRead)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification['message'],
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _formatTimestamp(timestamp),
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatTimestamp(String timestamp) {
    try {
      final dateTime = DateTime.parse(timestamp);
      final now = DateTime.now();
      final difference = now.difference(dateTime);

      if (difference.inDays == 0) {
        return 'Hari ini ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
      } else if (difference.inDays == 1) {
        return 'Kemarin ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
      } else if (difference.inDays < 7) {
        return '${difference.inDays} hari yang lalu';
      } else {
        return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
      }
    } catch (e) {
      return timestamp;
    }
  }

  void _markAsRead(String notificationId) {
    setState(() {
      final notification = _notifications.firstWhere((notif) => notif['id'] == notificationId);
      notification['isRead'] = true;
    });
  }

  void _markAllAsRead() {
    setState(() {
      for (var notification in _notifications) {
        notification['isRead'] = true;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Semua notifikasi telah ditandai sebagai dibaca')),
    );
  }
}