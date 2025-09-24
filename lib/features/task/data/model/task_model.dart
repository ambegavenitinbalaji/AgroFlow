class Task {
  final String id;
  final String title;
  final String type;
  final String status;
  final String? assignedTo;
  final DateTime? dueDate;

  Task({
    required this.id,
    required this.title,
    required this.type,
    required this.status,
    this.assignedTo,
    this.dueDate,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['_id'],
      title: json['title'] ?? "",
      type: json['type'] ?? "",
      status: json['status'] ?? "pending",
      assignedTo: json['assignedTo'] is Map
          ? json['assignedTo']['_id']
          : json['assignedTo'],
      dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "type": type,
      "status": status,
      "assignedTo": assignedTo,
      "dueDate": dueDate?.toIso8601String(),
    };
  }
}
