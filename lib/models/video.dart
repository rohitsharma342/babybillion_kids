class Video {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final String videoUrl;
  final Duration duration;
  final String category;
  final List<String> ageGroups;
  final int likes;
  final int dislikes;
  final DateTime createdAt;
  bool isLiked;
  bool isDisliked;

  Video({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.duration,
    required this.category,
    required this.ageGroups,
    required this.likes,
    required this.dislikes,
    required this.createdAt,
    this.isLiked = false,
    this.isDisliked = false,
  });

  factory Video.fromJson(Map<String, dynamic> json) {
    return Video(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      thumbnailUrl: json['thumbnailUrl'],
      videoUrl: json['videoUrl'],
      duration: Duration(seconds: json['duration']),
      category: json['category'],
      ageGroups: List<String>.from(json['ageGroups']),
      likes: json['likes'],
      dislikes: json['dislikes'],
      createdAt: DateTime.parse(json['createdAt']),
      isLiked: json['isLiked'] ?? false,
      isDisliked: json['isDisliked'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'videoUrl': videoUrl,
      'duration': duration.inSeconds,
      'category': category,
      'ageGroups': ageGroups,
      'likes': likes,
      'dislikes': dislikes,
      'createdAt': createdAt.toIso8601String(),
      'isLiked': isLiked,
      'isDisliked': isDisliked,
    };
  }

  String get formattedDuration {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}