/// Полная карта маршрутов приложения. Пути и имена не локализуются;
/// динамические сегменты парсятся безопасно.
abstract final class AppRoutes {
  static const home = '/';
  static const diary = '/diary';
  static const pets = '/pets';
  static const procedures = '/procedures';
  static const analytics = '/analytics';
  static const more = '/more';
  static const notifications = '/notifications';
  static const notFound = '/not-found';

  static const entryNew = '/diary/new';
  static const entryEdit = '/diary/:id/edit';

  static const petNew = '/pets/new';
  static const petEdit = '/pets/:id/edit';

  static const procedureNew = '/procedures/new';
  static const feedingProcedureNew = '/feeding/procedure-new';
  static const procedureEdit = '/procedures/:id/edit';
  static const procedureCategories = '/procedure-categories';
  static const procedureCategoryNew = '/procedure-categories/new';
  static const procedureCategoryEdit = '/procedure-categories/:id/edit';

  static const settings = '/more/settings';
  static const medicines = '/more/settings/medicines';
  static const medicineNew = '/more/settings/medicines/new';
  static const medicineEdit = '/more/settings/medicines/:id/edit';
  static const about = '/more/about';

  static const health = '/health';
  static const healthHistory = '/health/history';
  static const healthHistoryNew = '/health/history/new';
  static const healthHistoryEdit = '/health/history/:id/edit';
  static const healthNew = '/health/new';
  static const healthEdit = '/health/:id/edit';
  static const medicationHistory = '/health/medications';
  static const weightNew = '/weight/new';
  static const weightEdit = '/weight/:id/edit';
  static const feeding = '/feeding';
  static const feedingHistory = '/feeding/history';
  static const documents = '/documents';
  static const documentNew = '/documents/new';
  static const documentEdit = '/documents/:id/edit';

  static String entryEditPath(int id) => '/diary/$id/edit';
  static String petEditPath(int id) => '/pets/$id/edit';
  static String procedureEditPath(int id) => '/procedures/$id/edit';
  static String procedureCategoryEditPath(int id) =>
      '/procedure-categories/$id/edit';
  static String healthEditPath(int id) => '/health/$id/edit';
  static String healthNewPath(int petId) => '/health/new?petId=$petId';
  static String healthHistoryEditPath(int id) => '/health/history/$id/edit';
  static String weightEditPath(int id) => '/weight/$id/edit';
  static String documentEditPath(int id) => '/documents/$id/edit';
  static String medicineEditPath(int id) => '/more/settings/medicines/$id/edit';

  /// Безопасный парс положительного decimal id; иначе `null`.
  static int? parseId(String? raw) {
    final value = int.tryParse(raw ?? '');
    if (value == null || value <= 0) return null;
    return value;
  }
}
