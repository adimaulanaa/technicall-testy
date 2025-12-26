class LocationModel {
  const LocationModel({
    required this.latitude,
    required this.longitude,
    this.isMocked = false,
  });

  final double latitude;
  final double longitude;
  final bool isMocked;

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'latitude': latitude});
    result.addAll({'longitude': longitude});
    result.addAll({'is_mocked': isMocked});

    return result;
  }

  factory LocationModel.fromMap(Map<String, dynamic> map) {
    return LocationModel(
      latitude: map['latitude']?.toDouble() ?? 0.0,
      longitude: map['longitude']?.toDouble() ?? 0.0,
      isMocked: map['is_mocked'] ?? false,
    );
  }
}
