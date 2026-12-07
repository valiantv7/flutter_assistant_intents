#if canImport(AppIntents)
import AppIntents

// MARK: - App Intents package
//
// This file used to declare the plugin's built-in AddTask/CompleteTask/
// QueryTasks `AppIntent`s and their `AppShortcutsProvider`. Modern Xcode
// aggregates App Intents from statically linked Swift packages into the host
// app's metadata, so those intents surfaced in the Shortcuts app even when a
// host opted out with `task_preset: none` — they could not be turned off.
//
// The task-preset intents are now generated into the host's Runner target by
// `dart run flutter_assistant_intents:generate` (see `task_preset` in
// assistant_intents.yaml), so each app controls whether they exist at all.
// `ISO8601DateFormatter` parsing for donations lives on
// `AssistantIntentBridge.iso8601`.

/// Retained only so hand-written `AppIntentsPackage` re-exports from older
/// hosts still compile. It contributes no intents; declare task-preset
/// intents through the generator instead.
@available(iOS 17.0, *)
public struct FlutterAssistantIntentsPackage: AppIntentsPackage {}
#endif
