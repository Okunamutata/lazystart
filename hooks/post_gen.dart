import 'dart:io';
import 'package:mason/mason.dart';

void run(HookContext context) async {
  final name = context.vars['name'] as String;
  final org = context.vars['org'] as String;
  final projectName = name.replaceAll('-', '_').replaceAll(' ', '_').toLowerCase();

  final outputDir = Directory.current;
  final pubspecFile = File('${outputDir.path}/pubspec.yaml');

  // Save the templated pubspec.yaml before flutter create overwrites it
  final savedPubspec = pubspecFile.readAsStringSync();

  final progress = context.logger.progress('Running flutter create for platform directories');

  final result = await Process.run(
    'flutter',
    ['create', '--org', org, '--project-name', projectName, '.'],
    workingDirectory: outputDir.path,
  );

  if (result.exitCode != 0) {
    progress.fail('flutter create failed');
    context.logger.err(result.stderr.toString());
    exit(result.exitCode);
  }

  // Restore our pubspec.yaml (flutter create would have overwritten it)
  pubspecFile.writeAsStringSync(savedPubspec);

  progress.complete('Platform directories generated');
  context.logger.success('✓ Project "${projectName}" is ready. Run `make get` to install dependencies.');
}
