/// Helpers for interpreting the outcome of a background repository sync.
///
/// A sync must not be reported as successful when an inner operation failed,
/// even if neither pull nor push returned a nullable failure result.
bool isSyncResultSuccessful({
  required bool innerError,
  required bool? pullResult,
  required bool? pushResult,
}) {
  return !innerError && pullResult != null && pushResult != null;
}
