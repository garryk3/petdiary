/// Лекарство из справочника (название и описание).
final class Medicine {
  const Medicine({
    required this.id,
    required this.name,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final String description;
  final DateTime createdAt;
  final DateTime updatedAt;

  Medicine copyWith({String? name, String? description, DateTime? updatedAt}) =>
      Medicine(
        id: id,
        name: name ?? this.name,
        description: description ?? this.description,
        createdAt: createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}
