# flutter_assistant_intents example

Minimal in-memory task app wired to `flutter_assistant_intents`:

- **Task preset** — `onAddTask` / `onCompleteTask` / `onQueryTasks` back the
  generated Siri intents (iOS) and the "Add task" / "Today" launcher
  shortcuts (Android). `dart run flutter_assistant_intents:generate` writes
  the intents into `ios/Runner/AssistantIntents.g.swift`.
- **Generic action layer** — the `clear_completed` action is fulfilled in
  Dart (`onAction`) and exposed as a custom iOS intent with its own Siri
  phrases (`ios/Runner/AppDelegate.swift`) and a custom Android shortcut.

Run on a device:

```bash
flutter run
```

On iOS, the generator writes the task-preset and custom intents directly into
the Runner target, so no `AppIntentsPackage` re-export is needed.
