import 'package:drift/drift.dart';

/// Snippets table definition for Project Database.
/// Maps to the same 'snippets' table but generates a distinct companion class.
class ProjectSnippets extends Table {
  @override
  String get tableName => 'snippets';

  /// Optional foreign key to project (null for global snippets)
  TextColumn get id => text()();

  /// Unique identifier for the snippet
  TextColumn get projectId => text().nullable()();

  /// Snippet name
  TextColumn get name => text().withLength(min: 1, max: 255)();

  /// Snippet content (code and command)
  TextColumn get content => text()();

  /// Optional description
  TextColumn get description => text().nullable()();

  /// Position for ordering snippets (lower = higher in list)
  TextColumn get tags => text().withDefault(const Constant(''))();

  /// Tags as comma-separated string
  IntColumn get position => integer().withDefault(const Constant(1))();

  /// Whether the snippet should be visible to the LLM (included in system prompt/context)
  BoolColumn get isVisibleToLlm =>
      boolean().withDefault(const Constant(true))();

  /// Timestamp when the snippet was last updated
  DateTimeColumn get createdAt => dateTime()();

  /// Timestamp when the snippet was created
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
