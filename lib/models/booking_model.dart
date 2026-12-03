class BookingModel {
  final String id;
  final String customerEmail;
  final String customerName;
  final String phone;
  final String address;
  final String serviceId;
  final String serviceName;
  final String complaint;
  final String? photoPath;
  final String preferredDate;
  final String status; // Pending, Confirmed, In-Progress, Completed
  final String createdAt;

  BookingModel({
    required this.id,
    required this.customerEmail,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.serviceId,
    required this.serviceName,
    required this.complaint,
    this.photoPath,
    required this.preferredDate,
    this.status = 'Pending',
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'customerEmail': customerEmail,
        'customerName': customerName,
        'phone': phone,
        'address': address,
        'serviceId': serviceId,
        'serviceName': serviceName,
        'complaint': complaint,
        'photoPath': photoPath,
        'preferredDate': preferredDate,
        'status': status,
        'createdAt': createdAt,
      };

  factory BookingModel.fromMap(Map<String, dynamic> m) => BookingModel(
        id: m['id'],
        customerEmail: m['customerEmail'],
        customerName: m['customerName'],
        phone: m['phone'],
        address: m['address'],
        serviceId: m['serviceId'],
        serviceName: m['serviceName'],
        complaint: m['complaint'],
        photoPath: m['photoPath'],
        preferredDate: m['preferredDate'],
        status: m['status'] ?? 'Pending',
        createdAt: m['createdAt'],
      );
}
