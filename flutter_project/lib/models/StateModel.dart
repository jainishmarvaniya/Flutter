class StateModel {
  final int? id;
  final int countryId;
  final String name;

  StateModel({
    this.id,
    required this.countryId,
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'country_id': countryId,
      'name': name,
    };
  }

  factory StateModel.fromMap(Map<String, dynamic> map) {
    return StateModel(
      id: map['id'],
      countryId: map['country_id'] ?? 0,
      name: map['name'] ?? '',
    );
  }
}
