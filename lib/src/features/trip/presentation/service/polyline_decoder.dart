import 'package:google_maps_flutter/google_maps_flutter.dart';

/// Decodes an encoded polyline string (Google Maps format) into a list of LatLng points
/// This implements the Google Maps Encoded Polyline Algorithm Format
/// See: https://developers.google.com/maps/documentation/utilities/polylinealgorithm
class PolylineDecoder {
  /// Decodes an encoded polyline string into a list of LatLng points
  ///
  /// [encoded] - The encoded polyline string from Google Maps API
  /// Returns a list of LatLng points representing the route
  ///
  /// Throws [FormatException] if the encoded string is invalid
  static List<LatLng> decodePolyline(String encoded) {
    if (encoded.isEmpty) {
      return [];
    }

    final List<LatLng> points = [];
    int index = 0;
    int lat = 0;
    int lng = 0;

    try {
      while (index < encoded.length) {
        int shift = 0;
        int result = 0;
        int byte;

        // Decode latitude delta
        do {
          if (index >= encoded.length) {
            throw FormatException(
              'Unexpected end of encoded polyline at latitude decoding',
            );
          }
          byte = encoded.codeUnitAt(index++) - 63;
          if (byte < 0 || byte > 127) {
            throw FormatException(
              'Invalid byte value in encoded polyline: $byte',
            );
          }
          result |= (byte & 0x1F) << shift;
          shift += 5;
        } while (byte >= 0x20);

        final int deltaLat = ((result & 1) != 0)
            ? ~(result >> 1)
            : (result >> 1);
        lat += deltaLat;

        shift = 0;
        result = 0;

        // Decode longitude delta
        do {
          if (index >= encoded.length) {
            throw FormatException(
              'Unexpected end of encoded polyline at longitude decoding',
            );
          }
          byte = encoded.codeUnitAt(index++) - 63;
          if (byte < 0 || byte > 127) {
            throw FormatException(
              'Invalid byte value in encoded polyline: $byte',
            );
          }
          result |= (byte & 0x1F) << shift;
          shift += 5;
        } while (byte >= 0x20);

        final int deltaLng = ((result & 1) != 0)
            ? ~(result >> 1)
            : (result >> 1);
        lng += deltaLng;

        // Convert to decimal degrees (encoded values are multiplied by 1e5)
        final double latitude = lat / 1e5;
        final double longitude = lng / 1e5;

        // Validate coordinates
        if (latitude < -90 ||
            latitude > 90 ||
            longitude < -180 ||
            longitude > 180) {
          throw FormatException(
            'Invalid coordinates: lat=$latitude, lng=$longitude',
          );
        }

        points.add(LatLng(latitude, longitude));
      }
    } catch (e) {
      throw FormatException('Failed to decode polyline: $e', encoded, index);
    }

    if (points.isEmpty) {
      throw FormatException('Decoded polyline is empty');
    }

    return points;
  }
}
