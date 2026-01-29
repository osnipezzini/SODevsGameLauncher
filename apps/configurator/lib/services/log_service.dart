import 'dart:async';
import '../core/models/log_entry.dart';

abstract class LogService {
  /// Stream of new log entries
  Stream<LogEntry> get logStream;

  /// history of logs
  List<LogEntry> get logs;

  /// Add a log from an external source (e.g. Rust backend)
  void addBackendLog(LogEntry entry);

  void clearLogs();
}
