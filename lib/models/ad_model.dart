class AdModel {
  final String id;
  final String userId;
  final String title;
  final String description;
  final double price;
  final String city;
  final DateTime createdAt;

  AdModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.price,
    required this.city,
    required this.createdAt,
  });

  /// تحويل من JSON (قادِم من Supabase)
  factory AdModel.fromMap(Map<String, dynamic> map) {
    return AdModel(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      price: (map['price'] as num).toDouble(),
      city: map['city'] as String,
      createdAt: DateTime.parse(map['created_at']),
    );
  }

  /// تحويل إلى JSON (للإرسال إلى Supabase)
  Map<String, dynamic> toMap() {
    return {
      'user_id': userId,
      'title': title,
      'description': description,
      'price': price,
      'city': city,
    };
  }
}
