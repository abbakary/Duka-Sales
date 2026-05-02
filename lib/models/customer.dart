class Customer {
  final String id;
  final String name;
  final String? phone;
  final String? email;
  final String? address;
  final double creditLimit;
  final double currentDebt;

  Customer({
    required this.id,
    required this.name,
    this.phone,
    this.email,
    this.address,
    required this.creditLimit,
    required this.currentDebt,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      email: json['email'],
      address: json['address'],
      creditLimit: (json['credit_limit'] ?? 0).toDouble(),
      currentDebt: (json['current_debt'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'address': address,
      'credit_limit': creditLimit,
      'current_debt': currentDebt,
    };
  }
}
