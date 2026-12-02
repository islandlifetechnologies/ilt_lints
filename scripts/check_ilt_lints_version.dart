import 'dart:io';

const String _lintsYamlPath = 'packages/ilt_lints/lib/lints.yaml';
const String _packageDir = 'packages/ilt_lints';
const String _pubspecPath = 'packages/ilt_lints/pubspec.yaml';

String _cleanYamlScalar(String raw) {
  var value = raw.split('#').first.trim();
  if (value.length >= 2 &&
      ((value.startsWith("'") && value.endsWith("'")) ||
          (value.startsWith('"') && value.endsWith('"')))) {
    value = value.substring(1, value.length - 1).trim();
  }
  return value;
}

String? _readLintsVersion(File file) {
  var inPlugins = false;
  var inIltLints = false;
  var pluginsIndent = 0;
  var iltLintsIndent = 0;
  final versionPattern = RegExp(r'^version:\s*(.+?)\s*$');

  for (final line in file.readAsLinesSync()) {
    final trimmed = line.trim();
    if (trimmed.isEmpty || trimmed.startsWith('#')) {
      continue;
    }

    final indent = line.length - line.trimLeft().length;

    if (!inPlugins) {
      if (trimmed == 'plugins:') {
        inPlugins = true;
        pluginsIndent = indent;
      }
      continue;
    }

    if (indent <= pluginsIndent) {
      inPlugins = false;
      inIltLints = false;
      continue;
    }

    if (!inIltLints) {
      if (trimmed == 'ilt_lints:') {
        inIltLints = true;
        iltLintsIndent = indent;
      }
      continue;
    }

    if (indent <= iltLintsIndent) {
      inIltLints = false;
      continue;
    }

    final match = versionPattern.firstMatch(trimmed);
    if (match != null) {
      return _cleanYamlScalar(match.group(1)!);
    }
  }

  return null;
}

String? _readPubspecVersion(File file) {
  final versionPattern = RegExp(r'^version:\s*(.+?)\s*$');
  for (final line in file.readAsLinesSync()) {
    final match = versionPattern.firstMatch(line);
    if (match != null) {
      return _cleanYamlScalar(match.group(1)!);
    }
  }
  return null;
}

void main() {
  final pubspecFile = File(_pubspecPath);
  if (!pubspecFile.existsSync()) {
    stderr.writeln('Error: $_pubspecPath not found.');
    exitCode = 1;
    return;
  }

  final lintsYamlFile = File(_lintsYamlPath);
  if (!lintsYamlFile.existsSync()) {
    stderr.writeln('Error: $_lintsYamlPath not found.');
    exitCode = 1;
    return;
  }

  final pubspecVersion = _readPubspecVersion(pubspecFile);
  if (pubspecVersion == null || pubspecVersion.isEmpty) {
    stderr.writeln("Error: Could not find 'version' in $_pubspecPath.");
    exitCode = 1;
    return;
  }

  final lintsVersion = _readLintsVersion(lintsYamlFile);
  if (lintsVersion == null || lintsVersion.isEmpty) {
    stderr.writeln(
      "Error: Could not find 'plugins.ilt_lints.version' in $_lintsYamlPath.",
    );
    exitCode = 1;
    return;
  }

  final normalizedLintsVersion = lintsVersion.startsWith('^')
      ? lintsVersion.substring(1)
      : lintsVersion;

  if (normalizedLintsVersion != pubspecVersion) {
    stderr.writeln('Version mismatch in $_packageDir:');
    stderr.writeln('  $_pubspecPath: $pubspecVersion');
    stderr.writeln(
      '  $_lintsYamlPath: $lintsVersion (expected ^$pubspecVersion or $pubspecVersion)',
    );
    exitCode = 1;
  }
}
