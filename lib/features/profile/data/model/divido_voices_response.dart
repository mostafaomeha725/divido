class DividoVoicesResponse {
  final bool success;
  final String message;
  final DividoVoicesData? data;
  final Map<String, dynamic> errors;
  final Map<String, dynamic> meta;

  DividoVoicesResponse({
    required this.success,
    required this.message,
    this.data,
    required this.errors,
    required this.meta,
  });

  factory DividoVoicesResponse.fromJson(Map<String, dynamic> json) {
    return DividoVoicesResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data:
          json['data'] != null ? DividoVoicesData.fromJson(json['data']) : null,
      errors: json['errors'] ?? {},
      meta: json['meta'] ?? {},
    );
  }
}

class DividoVoicesData {
  final CommunityGrowth communityGrowth;
  final List<DividoVoiceVideo> videos;
  final List<DividoVoiceStory> stories;

  DividoVoicesData({
    required this.communityGrowth,
    required this.videos,
    required this.stories,
  });

  factory DividoVoicesData.fromJson(Map<String, dynamic> json) {
    return DividoVoicesData(
      communityGrowth: json['community_growth'] != null
          ? CommunityGrowth.fromJson(json['community_growth'])
          : CommunityGrowth(investorsCount: 0),
      videos: (json['videos'] as List<dynamic>?)
              ?.map((e) => DividoVoiceVideo.fromJson(e))
              .toList() ??
          [],
      stories: (json['stories'] as List<dynamic>?)
              ?.map((e) => DividoVoiceStory.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class CommunityGrowth {
  final int investorsCount;

  CommunityGrowth({required this.investorsCount});

  factory CommunityGrowth.fromJson(Map<String, dynamic> json) {
    return CommunityGrowth(
      investorsCount: json['investors_count'] ?? 0,
    );
  }
}

class DividoVoiceVideo {
  final int id;
  final String title;
  final String video;
  final String description;

  DividoVoiceVideo({
    required this.id,
    required this.title,
    required this.video,
    required this.description,
  });

  factory DividoVoiceVideo.fromJson(Map<String, dynamic> json) {
    return DividoVoiceVideo(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      video: json['video'] ?? '',
      description: json['description'] ?? '',
    );
  }
}

class DividoVoiceStory {
  final int id;
  final String title;
  final List<String> image;
  final String description;

  DividoVoiceStory({
    required this.id,
    required this.title,
    required this.image,
    required this.description,
  });

  factory DividoVoiceStory.fromJson(Map<String, dynamic> json) {
    return DividoVoiceStory(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      image: (json['image'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      description: json['description'] ?? '',
    );
  }
}
