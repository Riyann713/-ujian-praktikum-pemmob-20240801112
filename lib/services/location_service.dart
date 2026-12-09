import 'package:geolocator/geolocator.dart';

class LocationResult {
  final double latitude;
  final double longitude;
  final bool isFallback;
  final String message;

  LocationResult({
    required this.latitude,
    required this.longitude,
    required this.isFallback,
    required this.message,
  });
}

class LocationService {
  static const double defaultLat = -6.1754;
  static const double defaultLng = 106.8272;

  static Future<LocationResult> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    try {
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return LocationResult(
          latitude: defaultLat,
          longitude: defaultLng,
          isFallback: true,
          message: 'Layanan lokasi tidak aktif, menggunakan koordinat Kampus.',
        );
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return LocationResult(
            latitude: defaultLat,
            longitude: defaultLng,
            isFallback: true,
            message: 'Izin lokasi ditolak, menggunakan koordinat Kampus.',
          );
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return LocationResult(
          latitude: defaultLat,
          longitude: defaultLng,
          isFallback: true,
          message: 'Izin lokasi ditolak permanen, menggunakan koordinat Kampus.',
        );
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          timeLimit: Duration(seconds: 5),
        ),
      );

      return LocationResult(
        latitude: position.latitude,
        longitude: position.longitude,
        isFallback: false,
        message: 'Lokasi berhasil diambil.',
      );
    } catch (e) {
      return LocationResult(
        latitude: defaultLat,
        longitude: defaultLng,
        isFallback: true,
        message: 'Gagal mengambil lokasi, menggunakan koordinat Kampus.',
      );
    }
  }
}
