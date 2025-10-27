class NotificationResponse {
  final bool success;
  final String message;
  final Map<String, NotificationData>? data;
  final Map<String, dynamic> errors;
  final NotificationMeta? meta;

  NotificationResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    this.meta,
  });

  factory NotificationResponse.fromJson(Map<String, dynamic> json) {
    Map<String, NotificationData>? notificationsMap;

    if (json['data'] != null && json['data'] is Map) {
      notificationsMap = {};
      final dataMap = json['data'] as Map<String, dynamic>;
      dataMap.forEach((key, value) {
        if (value is Map) {
          notificationsMap![key] = NotificationData.fromJson(
            Map<String, dynamic>.from(value),
          );
        }
      });
    }

    return NotificationResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: notificationsMap,
      errors: json['errors'] ?? {},
      meta: json['meta'] != null
          ? NotificationMeta.fromJson(json['meta'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data?.map(
        (key, value) => MapEntry(key, value.toJson()),
      ),
      'errors': errors,
      'meta': meta?.toJson(),
    };
  }
}

class NotificationData {
  final String id;
  final String title;
  final String description;
  final bool isRead;
  final String notificationDate;
  final String createdAt;

  NotificationData({
    required this.id,
    required this.title,
    required this.description,
    required this.isRead,
    required this.notificationDate,
    required this.createdAt,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      isRead: json['is_read'] ?? false,
      notificationDate: json['notification_date'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'is_read': isRead,
      'notification_date': notificationDate,
      'created_at': createdAt,
    };
  }
}

class NotificationMeta {
  final int currentPage;
  final int total;
  final int unreadCount;

  NotificationMeta({
    required this.currentPage,
    required this.total,
    required this.unreadCount,
  });

  factory NotificationMeta.fromJson(Map<String, dynamic> json) {
    return NotificationMeta(
      currentPage: json['current_page'] ?? 0,
      total: json['total'] ?? 0,
      unreadCount: json['unread_count'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'total': total,
      'unread_count': unreadCount,
    };
  }
}
