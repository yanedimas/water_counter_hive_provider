class Contact {
  final String id;
  final String name;
  final String phone;
  final String description;

  Contact(
      {required this.id,
      required this.name,
      required this.phone,
      required this.description});

  Contact copyWith(
      {String? id, String? name, String? phone, String? description}) {
    return Contact(
        id: id ?? this.id,
        name: name ?? this.name,
        phone: phone ?? this.phone,
        description: description ?? this.description);
  }
}
