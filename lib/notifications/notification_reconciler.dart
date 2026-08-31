import '../data/local/tcal_database.dart';

final class NotificationReconciler {
  const NotificationReconciler(this._database);

  final TCalDatabase _database;

  /// Consumes one coalesced durable request after a successful platform pass.
  Future<void> markReconciled() => (_database.delete(
    _database.notificationReconcileOutbox,
  )..where((row) => row.id.equals('notification_reconcile'))).go();
}
