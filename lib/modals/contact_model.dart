class ContactModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String time;
  final String status;
  final String message;
  final DateTime createdAt;

  ContactModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.time,
    required this.status,
    required this.message,
    required this.createdAt,
  });

  factory ContactModel.fromFirestore(String id, Map<String, dynamic> data) {
    return ContactModel(
      id: id,
      name: data["name"] ?? "",
      email: data["email"] ?? "",
      phone: data["phone"] ?? "",
      time: data["time"] ?? "",
      status: data["status"] ?? "",
      message: data["message"] ?? "",
      createdAt: (data["createdAt"]?.toDate() ?? DateTime.now()),
    );
  }
}
