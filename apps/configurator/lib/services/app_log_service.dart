import 'dart:async';
import 'dart:developer' as developer;
import 'package:logging/logging.dart' as logging;
import '../core/models/log_entry.dart';
import 'log_service.dart';

class AppLogService implements LogService {
  final _logController = StreamController<LogEntry>.broadcast();
  final List<LogEntry> _logs = [];

  @override
  Stream<LogEntry> get logStream => _logController.stream;

  @override
  List<LogEntry> get logs => List.unmodifiable(_logs);

  AppLogService() {
    // Listen to Flutter logs
    logging.Logger.root.onRecord.listen((record) {
      final entry = _mapFlutterRecord(record);
      _addLog(entry);
    });
  }

  void _addLog(LogEntry entry) {
    _logs.add(entry);
    // Optional: limit buffer size
    if (_logs.length > 1000) {
      _logs.removeAt(0);
    }
    _logController.add(entry);

    // Also output to console for development visibility
    if (entry.source == LogSource.backend) {
      developer.log(
        '[BACKEND] ${entry.message}',
        name: 'rust',
        time: entry.timestamp,
      );
    }
  }

  @override
  void addBackendLog(LogEntry entry) {
    _addLog(entry);
  }

  @override
  void clearLogs() {
    _logs.clear();
  }

  LogEntry _mapFlutterRecord(logging.LogRecord record) {
    return LogEntry(
      timestamp: record.time,
      level: _mapLevel(record.level),
      source: LogSource.flutter,
      message: record.message,
      error: record.error?.toString(),
    );
  }

  LogLevel _mapLevel(logging.Level level) {
    if (level >= logging.Level.SEVERE) return LogLevel.error;
    if (level >= logging.Level.WARNING) return LogLevel.warning;
    if (level >= logging.Level.CONFIG) return LogLevel.debug;
    return LogLevel.info;
  }
}
