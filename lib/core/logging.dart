
void logInfo(String message) {
  // Replace with your logger later
  // ignore: avoid_print
  print('[INFO] $message');
}
void logError(Object e, [StackTrace? st]) {
  // ignore: avoid_print
  print('[ERROR] $e\n$st');
}
