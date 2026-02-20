class AcademyStoriesResponse {
  final bool success;
  final String message;
  final AcademyStoriesData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  AcademyStoriesResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory AcademyStoriesResponse.fromJson(Map<String, dynamic> json) {
    return AcademyStoriesResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? AcademyStoriesData.fromJson(json['data'])
          : null,
      errors: json['errors'] ?? {},
      meta: json['meta'] ?? {},
    );
  }
}

class AcademyStoriesData {
  final List<AcademyStory> items;

  AcademyStoriesData({required this.items});

  factory AcademyStoriesData.fromJson(Map<String, dynamic> json) {
    return AcademyStoriesData(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => AcademyStory.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class AcademyStory {
  final String id;
  final String badgeText;
  final String title;
  final String description;
  final String authorName;
  final String authorTitle;
  final String coverImageUrl;
  final String authorAvatarUrl;
  final String videoUrl;
  final bool hasVideo;

  AcademyStory({
    required this.id,
    required this.badgeText,
    required this.title,
    required this.description,
    required this.authorName,
    required this.authorTitle,
    required this.coverImageUrl,
    required this.authorAvatarUrl,
    required this.videoUrl,
    required this.hasVideo,
  });

  factory AcademyStory.fromJson(Map<String, dynamic> json) {
    return AcademyStory(
      id: json['id']?.toString() ?? '',
      badgeText: json['badge_text'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      authorName: json['author_name'] ?? '',
      authorTitle: json['author_title'] ?? '',
      coverImageUrl: json['cover_image_url'] ?? '',
      authorAvatarUrl: json['author_avatar_url'] ?? '',
      videoUrl: json['video_url'] ?? '',
      hasVideo: json['has_video'] ?? false,
    );
  }
}
