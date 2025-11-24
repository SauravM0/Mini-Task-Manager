class Task {
  final String id;
  final String title;
  final String description;

  const Task({
    required this.id,
    required this.title,
    required this.description,
  });

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id']?.toString() ?? '',
      title: map['title'] as String? ?? '',
      description: map['description'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
    };
  }

  factory Task.fromJson(Map<String, dynamic> json) => Task.fromMap(json);

  Map<String, dynamic> toJson() => toMap();

  Task copyWith({
    String? id,
    String? title,
    String? description,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
    );
  }
}
