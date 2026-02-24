class AcademyInsightsResponse {
  final bool success;
  final String message;
  final AcademyInsightsData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  AcademyInsightsResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory AcademyInsightsResponse.fromJson(Map<String, dynamic> json) {
    return AcademyInsightsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? AcademyInsightsData.fromJson(json['data'])
          : null,
      errors: json['errors'] ?? {},
      meta: json['meta'] ?? {},
    );
  }
}

class AcademyInsightsData {
  final List<AcademyInsightItem> featured;
  final List<AcademyInsightItem> items;

  AcademyInsightsData({
    required this.featured,
    required this.items,
  });

  factory AcademyInsightsData.fromJson(Map<String, dynamic> json) {
    return AcademyInsightsData(
      featured: (json['featured'] as List<dynamic>?)
              ?.map((e) => AcademyInsightItem.fromJson(e))
              .toList() ??
          [],
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => AcademyInsightItem.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class AcademyInsightItem {
  final String id;
  final String? section;
  final bool isFeatured;
  final String? badgeText;
  final String? title;
  final String? description;
  final String? coverImageUrl;
  final String? videoUrl;
  final bool hasVideo;
  final int readTimeMinutes;

  AcademyInsightItem({
    required this.id,
    this.section,
    this.isFeatured = false,
    this.badgeText,
    this.title,
    this.description,
    this.coverImageUrl,
    this.videoUrl,
    this.hasVideo = false,
    this.readTimeMinutes = 0,
  });

  factory AcademyInsightItem.fromJson(Map<String, dynamic> json) {
    return AcademyInsightItem(
      id: json['id']?.toString() ?? '',
      section: json['section']?.toString(),
      isFeatured: json['is_featured'] ?? false,
      badgeText: json['badge_text']?.toString(),
      title: json['title']?.toString(),
      description: json['description']?.toString(),
      coverImageUrl: json['cover_image_url']?.toString(),
      videoUrl: json['video_url']?.toString(),
      hasVideo: json['has_video'] ?? false,
      readTimeMinutes: json['read_time_minutes'] ?? 0,
    );
  }
}
