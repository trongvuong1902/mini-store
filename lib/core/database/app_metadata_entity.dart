import 'package:objectbox/objectbox.dart';

/// Version of the local data layout, stored as a single row.
///
/// ObjectBox migrates *columns* on its own but knows nothing about a change of
/// shape — such as splitting one table into two. This row records whether such
/// a migration has run.
///
/// It exists rather than inferring the answer from the data ("has the batch
/// table any rows?") because that inference is wrong the moment a user deletes
/// their last batch, and re-running a split is not harmless.
@Entity()
class AppMetadataEntity {
  /// Creates the metadata row.
  AppMetadataEntity({this.id = 0, required this.schemaVersion});

  /// ObjectBox identifier. There is only ever one row.
  @Id()
  int id;

  /// Layout the data currently conforms to.
  ///
  /// * 1 — one product row per batch (before the split).
  /// * 2 — products and batches in separate tables.
  int schemaVersion;
}
