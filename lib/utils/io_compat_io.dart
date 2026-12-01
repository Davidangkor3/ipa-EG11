import 'dart:io' as io;
import 'package:flutter/widgets.dart';

export 'dart:io';

Widget buildLocalFileImage(
  String path, {
  BoxFit? fit,
  double? width,
  double? height,
  Widget Function(BuildContext, Object, StackTrace?)? errorBuilder,
}) {
  return Image.file(
    io.File(path),
    fit: fit,
    width: width,
    height: height,
    errorBuilder: errorBuilder,
  );
}

ImageProvider<Object> localFileImageProvider(String path) {
  return FileImage(io.File(path));
}
