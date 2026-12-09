class Task {
  final int id;
  final String title;
  final bool completed;
  final double latitude;
  final double longitude;

  Task({
    required this.id,
    required this.title,
    required this.completed,
    required this.latitude,
    required this.longitude,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      title: json['title']?.toString() ?? '',
      completed: json['completed'] == true || json['completed'] == 'true',
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'completed': completed,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  Task copyWith({
    int? id,
    String? title,
    bool? completed,
    double? latitude,
    double? longitude,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      completed: completed ?? this.completed,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}
