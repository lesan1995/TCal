import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tcal/data/local/tcal_database.dart';
import 'package:tcal/notifications/notification_reconciler.dart';

void main() {
  test(
    'reconciler clears the coalesced durable outbox request only on success',
    () async {
      final database = TCalDatabase(NativeDatabase.memory());
      await database
          .into(database.notificationReconcileOutbox)
          .insert(
            NotificationReconcileOutboxCompanion.insert(
              id: 'notification_reconcile',
              reason: 'event_saved',
              requestedAtUtcMillis: 1,
            ),
          );
      await NotificationReconciler(database).markReconciled();
      expect(
        await database.select(database.notificationReconcileOutbox).get(),
        isEmpty,
      );
      await database.close();
    },
  );
}
