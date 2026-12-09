import 'package:geolocator/geolocator.dart';

typedef Coordinates = Map<String, double>;

class LocationService {
  static const double fallbackLat = -6.1754;
  static const double fallbackLng = 106.8272;

  Future<Coordinates> getCurrentCoordinates() async {
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) {
        return {'latitude': fallbackLat, 'longitude': fallbackLng};
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return {'latitude': fallbackLat, 'longitude': fallbackLng};
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return {'latitude': fallbackLat, 'longitude': fallbackLng};
      }

      final pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
        timeLimit: const Duration(seconds: 5),
      );
      return {'latitude': pos.latitude, 'longitude': pos.longitude};
    } catch (_) {
      return {'latitude': fallbackLat, 'longitude': fallbackLng};
    }
  }
}