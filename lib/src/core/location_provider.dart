// request location service
import 'package:geolocator/geolocator.dart';

Future<void> openLocationSetting() async {
  await Geolocator.openLocationSettings();
}

Future<void> allowRequestPermission() async {
  await Geolocator.requestPermission();
}

Future<void> openAppSetting() async {
  await Geolocator.openAppSettings();
}

Future<bool> isLocationServiceEnabled() async {
  return await Geolocator.isLocationServiceEnabled();
}

