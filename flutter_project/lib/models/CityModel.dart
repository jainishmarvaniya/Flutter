class City {
  final int? id;
  final int stateId;
  final String name;

  City({
    this.id,
    required this.stateId,
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'state_id': stateId,
      'name': name,
    };
  }

  factory City.fromMap(Map<String, dynamic> map) {
    return City(
      id: map['id'],
      stateId: map['state_id'] ?? 0,
      name: map['name'] ?? '',
    );
  }
}
