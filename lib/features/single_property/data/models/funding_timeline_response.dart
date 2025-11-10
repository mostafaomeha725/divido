class FundingTimelineResponse {
  final bool success;
  final String message;
  final Map<String, FundingTimelineEvent> data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  FundingTimelineResponse({
    required this.success,
    required this.message,
    required this.data,
    required this.errors,
    required this.meta,
  });

  factory FundingTimelineResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    final Map<String, FundingTimelineEvent> events = {};
    if (json['data'] != null) {
      json['data'].forEach((key, value) {
        events[key] = FundingTimelineEvent.fromJson(value);
      });
    }

    return FundingTimelineResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: events,
      errors: json['errors'] ?? {},
      meta: json['meta'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};
    data.forEach((key, value) {
      dataMap[key] = value.toJson();
    });

    return {
      'success': success,
      'message': message,
      'data': dataMap,
      'errors': errors,
      'meta': meta,
    };
  }

  List<FundingTimelineEvent> get eventsList => data.values.toList();
}

class FundingTimelineEvent {
  final String id;
  final String title;
  final String description;
  final String eventDate;

  FundingTimelineEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.eventDate,
  });

  factory FundingTimelineEvent.fromJson(Map<String, dynamic> json) {
    return FundingTimelineEvent(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      eventDate: json['event_date'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'event_date': eventDate,
    };
  }
}
