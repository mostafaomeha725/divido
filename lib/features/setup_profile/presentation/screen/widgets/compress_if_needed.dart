import 'package:flutter_image_compress/flutter_image_compress.dart';

import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

const int _maxSizeKB = 2048;

Future<File?> compressIfNeeded(File? file) async {
  if (file == null) return null;

  final bytes = await file.length();
  final kb = bytes / 1024;

  if (kb <= _maxSizeKB) return file;

  final tempDir = await getTemporaryDirectory();
  final targetPath = p.join(
    tempDir.path,
    'compressed_${DateTime.now().millisecondsSinceEpoch}${p.extension(file.path)}',
  );

  final result = await FlutterImageCompress.compressAndGetFile(
    file.path,
    targetPath,
    quality: 70,
    minWidth: 1024,
    minHeight: 1024,
  );

  if (result == null) return file;

  final compressedFile = File(result.path);

  final newSizeKB = (await compressedFile.length()) / 1024;
  if (newSizeKB <= _maxSizeKB) {
    return compressedFile;
  }

  return compressedFile;
}
