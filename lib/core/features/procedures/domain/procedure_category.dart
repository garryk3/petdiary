/// Тип категории процедуры для аналитики и выполнения.
enum ProcedureCategoryKind { walk, feeding, other }

/// Категория процедуры ухода (предустановленная или созданная пользователем).
final class ProcedureCategory {
  const ProcedureCategory({
    required this.id,
    required this.name,
    required this.iconKey,
    this.kind = ProcedureCategoryKind.other,
    this.systemKey,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final String iconKey;
  final ProcedureCategoryKind kind;

  /// Ключ предустановленной категории: `walk | feeding | health`; null у кастомных.
  final String? systemKey;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isSystem => systemKey != null;

  bool get isHealth => systemKey == 'health';

  ProcedureCategory copyWith({
    String? name,
    String? iconKey,
    ProcedureCategoryKind? kind,
    DateTime? updatedAt,
  }) => ProcedureCategory(
    id: id,
    name: name ?? this.name,
    iconKey: iconKey ?? this.iconKey,
    kind: kind ?? this.kind,
    systemKey: systemKey,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
