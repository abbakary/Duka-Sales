class Company {
  final String id;
  final String name;
  final String? logo;
  final String? address;
  final String? phone;
  final String? email;
  final String currency;
  final String currencySymbol;
  final List<String>? types; // Business types: retail, pharmacy, building, wholesale

  Company({
    required this.id,
    required this.name,
    this.logo,
    this.address,
    this.phone,
    this.email,
    required this.currency,
    required this.currencySymbol,
    this.types,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: json['id'],
      name: json['name'],
      logo: json['logo'],
      address: json['address'],
      phone: json['phone'],
      email: json['email'],
      currency: json['currency'] ?? 'USD',
      currencySymbol: json['currency_symbol'] ?? r'$',
      types: (json['types'] as List<dynamic>?)?.cast<String>(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'logo': logo,
      'address': address,
      'phone': phone,
      'email': email,
      'currency': currency,
      'currency_symbol': currencySymbol,
      'types': types,
    };
  }
}
