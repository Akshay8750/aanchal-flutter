class BookingModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String date;
  final String time;
  final String message;
  final String status;
  final DateTime createdAt;

  BookingModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.date,
    required this.time,
    required this.message,
    required this.status,
    required this.createdAt,
  });

  factory BookingModel.fromFirestore(String id, Map<String, dynamic> data) {
    return BookingModel(
      id: id,
      name: data["name"] ?? "",
      email: data["email"] ?? "",
      phone: data["phone"] ?? "",
      date: data["date"] ?? "",
      time: data["time"] ?? "",
      status: data["status"] ?? "",
      message: data["message"] ?? "",
      createdAt: (data["createdAt"]?.toDate() ?? DateTime.now()),
    );
  }
}
