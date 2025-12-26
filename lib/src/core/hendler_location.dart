import 'package:geolocator/geolocator.dart';
import 'package:technical_test/src/core/location.dart';

Future<int> isPermissionStatus() async {
  final permission = await Geolocator.checkPermission();

  if (permission == LocationPermission.deniedForever) {
    return 1; // Permanently denied
  } else if (permission == LocationPermission.denied) {
    return 2; // Bisa diminta ulang
  } else if (permission == LocationPermission.always ||
      permission == LocationPermission.whileInUse) {
    return 3; // Granted
  }

  return 0; // Default/fallback (jika tidak dikenali)
}

Future<bool> checkAndRequestPermission() async {
  final checking = await isPermissionStatus();
  if (checking != 3) {
    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.deniedForever ||
        permission == LocationPermission.denied) {
      return false;
    } else {
      return true;
    }
  }
  return false;
}

Future<int> getLocationPermissionStatus() async {
  final permission = await Geolocator.checkPermission();

  if (permission == LocationPermission.deniedForever) {
    return 1; // Permanently denied
  } else if (permission == LocationPermission.denied) {
    return 2; // Denied tapi bisa diminta ulang
  } else if (permission == LocationPermission.always ||
      permission == LocationPermission.whileInUse) {
    final accuracyStatus = await Geolocator.getLocationAccuracy();
    if (accuracyStatus == LocationAccuracyStatus.precise) {
      return 4; // Granted + Precise
    } else if (accuracyStatus == LocationAccuracyStatus.reduced) {
      return 3; // Granted + Approximate
    }
  }

  return 1; // Tidak dikenali
}

Future<LocationModel> getCurrentLocation() async {
  final position = await Geolocator.getCurrentPosition(
    locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.best,
      timeLimit: Duration(seconds: 5),
    ),
    // desiredAccuracy: LocationAccuracy.best,
    // timeLimit: const Duration(seconds: 5),
  );
  LocationModel location = LocationModel(
    latitude: position.latitude,
    longitude: position.longitude,
    isMocked: position.isMocked,
  );

  return location;
}
