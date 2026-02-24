class AcademyLessonsResponse {
  final bool success;
  final String message;
  final AcademyLessonsData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  AcademyLessonsResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory AcademyLessonsResponse.fromJson(Map<String, dynamic> json) {
    return AcademyLessonsResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? AcademyLessonsData.fromJson(json['data'])
          : null,
      errors: json['errors'] ?? {},
      meta: json['meta'] ?? {},
    );
  }
}

class AcademyLessonsData {
  final List<AcademyLesson> items;
  final int completedCount;
  final int totalCount;

  AcademyLessonsData({
    required this.items,
    required this.completedCount,
    required this.totalCount,
  });

  factory AcademyLessonsData.fromJson(Map<String, dynamic> json) {
    return AcademyLessonsData(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => AcademyLesson.fromJson(e))
              .toList() ??
          [],
      completedCount: json['completed_count'] ?? 0,
      totalCount: json['total_count'] ?? 0,
    );
  }
}

class AcademyLesson {
  final String id;
  final String title;
  final String description;
  final String? imageUrl;
  final String? videoUrl;
  final bool completed;
  final String status;

  AcademyLesson({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    this.videoUrl,
    required this.completed,
    required this.status,
  });

  factory AcademyLesson.fromJson(Map<String, dynamic> json) {
    return AcademyLesson(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url']?.toString(),
      videoUrl: json['video_url']?.toString(),
      completed: json['completed'] ?? false,
      status: json['status'] ?? '',
    );
  }
}
