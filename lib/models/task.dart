class Task {
  final int id;
  final String title;
  bool completed;
  final double latitude;
  final double longitude;

  Task({
    required this.id,
    required this.title,
    required this.completed,
    this.latitude = 0.0,
    this.longitude = 0.0,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      title: json['title']?.toString() ?? '',
      completed: json['completed'] == true,
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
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

  static Map<String, int> countByStatus(List<Task> tasks) {
    return {
      'completed': tasks.where((t) => t.completed).length,
      'pending': tasks.where((t) => !t.completed).length,
    };
  }
}