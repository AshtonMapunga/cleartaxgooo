import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<NotificationItem> _notifications = [];
  bool _isLoading = false;
  NotificationFilter _currentFilter = NotificationFilter.all;

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  Future<void> _loadNotifications() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Mock notifications data
    final mockNotifications = [
      NotificationItem(
        id: '1',
        title: 'Ride Completed',
        message: 'Your trip to Chitungwiza has been completed successfully.',
        type: NotificationType.ride,
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        isRead: false,
        rideId: 'RIDE_001',
        iconData: Icons.check_circle,
        iconColor: Colors.green,
      ),
      NotificationItem(
        id: '2',
        title: 'Driver Assigned',
        message: 'Driver John with Toyota Camry (ABC-123) is on the way to pick you up.',
        type: NotificationType.ride,
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        isRead: true,
        rideId: 'RIDE_002',
        iconData: Icons.directions_car,
        iconColor: Colors.blue,
      ),
      NotificationItem(
        id: '3',
        title: 'Special Offer',
        message: 'Get 20% off on your next 3 rides! Use code: TAXI20',
        type: NotificationType.promotion,
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: false,
        promotionCode: 'TAXI20',
        iconData: Icons.local_offer,
        iconColor: Colors.orange,
      ),
      NotificationItem(
        id: '4',
        title: 'Payment Received',
        message: 'Payment of \$18.50 for ride to Chitungwiza has been received.',
        type: NotificationType.payment,
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
        isRead: true,
        amount: 18.50,
        iconData: Icons.credit_card,
        iconColor: Colors.purple,
      ),
      NotificationItem(
        id: '5',
        title: 'Ride Cancelled',
        message: 'Your scheduled ride for tomorrow at 9:00 AM has been cancelled.',
        type: NotificationType.ride,
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        isRead: true,
        iconData: Icons.cancel,
        iconColor: Colors.red,
      ),
      NotificationItem(
        id: '6',
        title: 'New Feature',
        message: 'You can now schedule rides in advance. Try it out!',
        type: NotificationType.system,
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
        isRead: false,
        iconData: Icons.new_releases,
        iconColor: Colors.blueAccent,
      ),
      NotificationItem(
        id: '7',
        title: 'Rating Reminder',
        message: 'Please rate your recent ride with Driver John.',
        type: NotificationType.system,
        timestamp: DateTime.now().subtract(const Duration(days: 3)),
        isRead: true,
        rideId: 'RIDE_003',
        iconData: Icons.star,
        iconColor: Colors.amber,
      ),
      NotificationItem(
        id: '8',
        title: 'Peak Hours',
        message: 'Expect higher fares during 5-7 PM due to high demand.',
        type: NotificationType.system,
        timestamp: DateTime.now().subtract(const Duration(days: 4)),
        isRead: true,
        iconData: Icons.timelapse,
        iconColor: Colors.deepOrange,
      ),
    ];

    setState(() {
      _notifications = mockNotifications;
      _isLoading = false;
    });
  }

  List<NotificationItem> get _filteredNotifications {
    switch (_currentFilter) {
      case NotificationFilter.all:
        return _notifications;
      case NotificationFilter.ride:
        return _notifications
            .where((n) => n.type == NotificationType.ride)
            .toList();
      case NotificationFilter.promotion:
        return _notifications
            .where((n) => n.type == NotificationType.promotion)
            .toList();
      case NotificationFilter.payment:
        return _notifications
            .where((n) => n.type == NotificationType.payment)
            .toList();
      case NotificationFilter.system:
        return _notifications
            .where((n) => n.type == NotificationType.system)
            .toList();
      case NotificationFilter.unread:
        return _notifications.where((n) => !n.isRead).toList();
    }
  }

  Future<void> _markAllAsRead() async {
    setState(() {
      for (var notification in _notifications) {
        notification.isRead = true;
      }
    });

    // Show confirmation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('All notifications marked as read'),
        backgroundColor: Colors.green[700],
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _clearAllNotifications() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Notifications'),
        content: const Text('Are you sure you want to clear all notifications?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _notifications.clear();
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('All notifications cleared'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
            ),
            child: const Text(
              'Clear All',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  void _showNotificationDetails(NotificationItem notification) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => NotificationDetailSheet(notification: notification),
    );
  }

  void _filterNotifications(NotificationFilter filter) {
    setState(() {
      _currentFilter = filter;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          PopupMenuButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            itemBuilder: (context) => [
              PopupMenuItem(
                child: const Text('Mark all as read'),
                onTap: _markAllAsRead,
              ),
              PopupMenuItem(
                child: const Text('Clear all'),
                onTap: _clearAllNotifications,
              ),
              const PopupMenuItem(
                child: Text('Notification settings'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter chips
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            color: Colors.grey[50],
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip(
                    label: 'All',
                    filter: NotificationFilter.all,
                    count: _notifications.length,
                  ),
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    label: 'Rides',
                    filter: NotificationFilter.ride,
                    count: _notifications
                        .where((n) => n.type == NotificationType.ride)
                        .length,
                  ),
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    label: 'Promotions',
                    filter: NotificationFilter.promotion,
                    count: _notifications
                        .where((n) => n.type == NotificationType.promotion)
                        .length,
                  ),
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    label: 'Unread',
                    filter: NotificationFilter.unread,
                    count: _notifications.where((n) => !n.isRead).length,
                  ),
                ],
              ),
            ),
          ),

          // Notifications list
          Expanded(
            child: _isLoading
                ? _buildLoadingState()
                : _filteredNotifications.isEmpty
                    ? _buildEmptyState()
                    : RefreshIndicator(
                        onRefresh: _loadNotifications,
                        child: ListView.separated(
                          padding: const EdgeInsets.only(top: 8),
                          itemCount: _filteredNotifications.length,
                          separatorBuilder: (context, index) =>
                              const Divider(height: 1),
                          itemBuilder: (context, index) {
                            final notification = _filteredNotifications[index];
                            return _buildNotificationItem(notification);
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required NotificationFilter filter,
    required int count,
  }) {
    final isSelected = _currentFilter == filter;
    return GestureDetector(
      onTap: () => _filterNotifications(filter),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.black : Colors.grey[300]!,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : Colors.black,
              ),
            ),
            if (count > 0) ...[
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  count.toString(),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.black : Colors.white,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationItem(NotificationItem notification) {
    final timeAgo = _getTimeAgo(notification.timestamp);
    
    return ListTile(
      onTap: () {
        setState(() {
          notification.isRead = true;
        });
        _showNotificationDetails(notification);
      },
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: notification.iconColor.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          notification.iconData,
          color: notification.iconColor,
          size: 20,
        ),
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              notification.title,
              style: TextStyle(
                fontWeight: notification.isRead 
                    ? FontWeight.normal 
                    : FontWeight.bold,
              ),
            ),
          ),
          if (!notification.isRead)
            Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.only(left: 4),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          Text(
            notification.message,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            timeAgo,
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 11,
            ),
          ),
        ],
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: Colors.grey[400],
      ),
    );
  }

  Widget _buildLoadingState() {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      height: 12,
                      color: Colors.grey[200],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: MediaQuery.of(context).size.width * 0.6,
                      height: 10,
                      color: Colors.grey[200],
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 60,
                      height: 10,
                      color: Colors.grey[200],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_off_outlined,
            size: 80,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            'No notifications',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'You\'re all caught up!',
            style: TextStyle(
              color: Colors.grey[500],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _loadNotifications,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Refresh',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  String _getTimeAgo(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return DateFormat('MMM d').format(timestamp);
    }
  }
}

class NotificationDetailSheet extends StatelessWidget {
  final NotificationItem notification;

  const NotificationDetailSheet({
    super.key,
    required this.notification,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          
          // Header with icon
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: notification.iconColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  notification.iconData,
                  color: notification.iconColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('MMM d, yyyy • hh:mm a').format(notification.timestamp),
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Message
          Text(
            notification.message,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
              height: 1.5,
            ),
          ),

          const SizedBox(height: 24),

          // Additional details based on notification type
          if (notification.rideId != null)
            _buildDetailRow('Ride ID:', notification.rideId!),
          
          if (notification.promotionCode != null)
            _buildDetailRow('Promo Code:', notification.promotionCode!),
          
          if (notification.amount != null)
            _buildDetailRow('Amount:', '\$${notification.amount!.toStringAsFixed(2)}'),

          const SizedBox(height: 32),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: const BorderSide(color: Colors.grey),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    'Close',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    // Handle action based on notification type
                    _handleNotificationAction(context, notification);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(
                    _getActionButtonText(notification.type),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  String _getActionButtonText(NotificationType type) {
    switch (type) {
      case NotificationType.ride:
        return 'View Ride';
      case NotificationType.promotion:
        return 'Use Code';
      case NotificationType.payment:
        return 'View Receipt';
      case NotificationType.system:
        return 'Learn More';
    }
  }

  void _handleNotificationAction(BuildContext context, NotificationItem notification) {
    switch (notification.type) {
      case NotificationType.ride:
        // Navigate to ride details
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Navigating to ride: ${notification.rideId}'),
            backgroundColor: Colors.green,
          ),
        );
        break;
      case NotificationType.promotion:
        // Apply promotion code
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Promo code ${notification.promotionCode} copied!'),
            backgroundColor: Colors.green,
          ),
        );
        break;
      case NotificationType.payment:
        // Show payment receipt
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Opening payment receipt...'),
            backgroundColor: Colors.green,
          ),
        );
        break;
      case NotificationType.system:
        // Show more info
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Opening details...'),
            backgroundColor: Colors.green,
          ),
        );
        break;
    }
  }
}

enum NotificationType {
  ride,
  promotion,
  payment,
  system,
}

enum NotificationFilter {
  all,
  ride,
  promotion,
  payment,
  system,
  unread,
}

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final NotificationType type;
  final DateTime timestamp;
  bool isRead;
  final IconData iconData;
  final Color iconColor;
  
  // Optional fields based on notification type
  final String? rideId;
  final String? promotionCode;
  final double? amount;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.timestamp,
    required this.isRead,
    required this.iconData,
    required this.iconColor,
    this.rideId,
    this.promotionCode,
    this.amount,
  });
}