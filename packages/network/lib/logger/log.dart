import 'dart:developer';

import 'package:netwoek/network/api/api.dart';
import 'package:flutter/foundation.dart';
import 'package:netwoek/network/api/response_and_requests/api_request.dart';
import 'package:netwoek/network/api/response_and_requests/api_response.dart';

class Logger {
  static void logProcess({
    required String tag,
    required String message,
    bool success = false,
  }) {
    log("${success ? "✅✅✅" : ""}::$message", name: tag, time: DateTime.now());
  }

  static void logError(dynamic error, String errorLocation) {
    if (kDebugMode) {
      log("", error: error, name: errorLocation);
    }
  }

  static String _bodyConverter(Map body, String endMessage) {
    List<String> keys = body.keys.map((e) => e.toString()).toList();
    List<String> values = body.values.map((e) => e.toString()).toList();
    String res = '||{\n';
    for (int i = 0; i < values.length; i++) {
      res += "||\t ${keys[i]}:${values[i].toString()}, \n";
    }
    res +=
        "||}\n -------------------------------------------------------- \n -------------------------------------------------------->>$endMessage";
    return res;
  }

  static void logApiRequest(ApiRequest request, type,
      {bool isMedia = false, Map<String, dynamic>? media}) {
    if (kDebugMode) {
      log("|| $type  ${request.url.toUpperCase()}\n${_bodyConverter(request.headers ?? {}, "END HEADERS>>")}\n${isMedia ? _bodyConverter((media ?? {}), "END MEDIA REQUEST") : ""}\n${_bodyConverter(( request.body ?? request.params ?? {}), "END REQUEST")}",//
          name: "API Request");
    }
  }

  /*static void logApiResponse(ApiResponse response) {
    if (kDebugMode) {
      log("||Status Code :${response.statusCode} \n \t\t\t   || success : ${response.success} \n \t\t\t ||for api : ${response.targetUrl}\n${_bodyConverter(response.result ?? {}, "END RESPONSE")}",
          name: "API Response");
    }
  }*/
}

class LogTags {
  static const String internetConnection = "Internet connection";

  static const String geolocator = "Geolocator";

  static const String permission = "Permission";

  static const String cash = "Cash";

  static const String navigator = "Navigator";

  static const String mapping = "Mapping";

  static const String firebaseMessaging = "Firebase Messaging";

  static const String initiateApp = "Initiate App";

  static const String performanceTracking = "PERFORMANCE TRACKER";

  static const String unknown = "Unknown";

  static const String widgetRebuild = "REBUILDING WIDGET";

  static const String otp = "OTP";

  static const String camera = "camera";

  static const String map = "MAP";

  static const String downloading = "DOWNLOADING";

  static const String savingImageToGallery = "SAVING IMAGE TO GALLERY";
  static const String appodeal = "APPODEAL";
}
