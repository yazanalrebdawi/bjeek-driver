import 'dart:io';

import 'package:network/enums/app_enums.dart';

class MediaOption{
  final List<File> files;
  final String key;
  final RequestType requestType;

  const MediaOption({
    required this.files,
    required this.key,
    required this.requestType,
  });

  
}
