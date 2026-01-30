// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:network/network/api/media_option.dart';

class ApiRequest {
  final String url;
  final Map<String, dynamic>? headers;
  final Map<String, dynamic>? params;
  final Map<String, dynamic>? body;
  final MediaOption? media;

  final bool allowCancellation;
  final bool withoutAcceptLanguage;

  ApiRequest({
    required this.url,
    this.body,
    this.media,
    this.params,
    this.headers,
    this.allowCancellation = true,
    this.withoutAcceptLanguage = false,
  });

  Future<Map<String, dynamic>> toMultiPart() async {
    if (media == null) return {...?params};

    final Map<String, dynamic> requestedMap = {
      ...?params,
    };

    // كل الملفات تحت نفس المفتاح "files"
    final List<MultipartFile> multipartFiles = [];
    for (final file in media!.files) {
      final mf = await MultipartFile.fromFile(file.path, filename: file.path.split('/').last);
      multipartFiles.add(mf);
    }

    ///hon 3dlt
    requestedMap[media!.key] = multipartFiles;

    return requestedMap;
  }
}
