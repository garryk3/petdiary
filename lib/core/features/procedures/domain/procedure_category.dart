/// Категория процедуры ухода (создаётся пользователем).
final class ProcedureCategory {
  const ProcedureCategory({
    required this.id,
    required this.name,
    required this.iconKey,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final String iconKey;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProcedureCategory copyWith({
    String? name,
    String? iconKey,
    DateTime? updatedAt,
  }) => ProcedureCategory(
    id: id,
    name: name ?? this.name,
    iconKey: iconKey ?? this.iconKey,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
