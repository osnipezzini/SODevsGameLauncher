enum LogSource { flutter, backend, hardware }

enum LogLevel { debug, info, warning, error }

class LogEntry {
  final DateTime timestamp;
  final LogLevel level;
  final LogSource source;
  final String message;
  final String? error;
  final Map<String, dynamic>? metadata;

  LogEntry({
    required this.timestamp,
    required this.level,
    required this.source,
    required this.message,
    this.error,
    this.metadata,
  });

  factory LogEntry.fromFlutter(dynamic record) {
    // Assuming 'record' is a LogRecord from logging package, but passing as dynamic to avoid direct dependency here if needed.
    // In practice, we'll map it in the service.
    return LogEntry(
      timestamp: DateTime.now(),
      level: LogLevel.info, // Placeholder
      source: LogSource.flutter,
      message: record.toString(),
    );
  }
}
