import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class LocationService {
  StreamSubscription<Position>? _positionStreamSubscription;
  Position? _currentPosition;
  final List<LatLng> _pathPoints = [];

  // Callbacks
  Function(LatLng)? onLocationUpdate;
  Function(double)? onDistanceUpdate;

  double _totalDistance = 0.0;
  LatLng? _lastPoint;

  Position? get currentPosition => _currentPosition;
  List<LatLng> get pathPoints => List.unmodifiable(_pathPoints);
  double get totalDistance => _totalDistance;
  bool get isTracking => _positionStreamSubscription != null;

  // Check if location services are enabled
  Future<bool> checkPermissions() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    // Check permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  // Get current position once
  Future<Position?> getCurrentPosition() async {
    try {
      final hasPermission = await checkPermissions();
      if (!hasPermission) return null;

      _currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      return _currentPosition;
    } catch (e) {
      print('Error getting current position: $e');
      return null;
    }
  }

  // Start real-time location tracking
  Future<void> startTracking() async {
    final hasPermission = await checkPermissions();
    if (!hasPermission) {
      throw Exception('Location permission not granted');
    }

    // Get initial position
    await getCurrentPosition();
    if (_currentPosition != null) {
      final initialPoint = LatLng(
        _currentPosition!.latitude,
        _currentPosition!.longitude,
      );
      _pathPoints.add(initialPoint);
      _lastPoint = initialPoint;
    }

    // Start position stream
    const LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 5, // Update every 5 meters
    );

    _positionStreamSubscription =
        Geolocator.getPositionStream(locationSettings: locationSettings).listen(
          (Position position) {
            _updatePosition(position);
          },
        );
  }

  // Update position and calculate distance
  void _updatePosition(Position position) {
    _currentPosition = position;
    final newPoint = LatLng(position.latitude, position.longitude);

    // Calculate distance from last point
    if (_lastPoint != null) {
      final distance = _calculateDistance(_lastPoint!, newPoint);

      // Only add point if moved significantly (avoid GPS drift)
      if (distance > 0.003) {
        // ~3 meters
        _pathPoints.add(newPoint);
        _totalDistance += distance;
        _lastPoint = newPoint;

        // Notify listeners
        onLocationUpdate?.call(newPoint);
        onDistanceUpdate?.call(_totalDistance);
      }
    } else {
      _pathPoints.add(newPoint);
      _lastPoint = newPoint;
      onLocationUpdate?.call(newPoint);
    }
  }

  // Calculate distance between two points in kilometers
  double _calculateDistance(LatLng point1, LatLng point2) {
    const Distance distance = Distance();
    return distance.as(LengthUnit.Kilometer, point1, point2);
  }

  // Stop tracking
  void stopTracking() {
    _positionStreamSubscription?.cancel();
    _positionStreamSubscription = null;
  }

  // Clear path and reset distance
  void clearPath() {
    _pathPoints.clear();
    _totalDistance = 0.0;
    _lastPoint = null;
  }

  // Get current speed in km/h
  double getCurrentSpeed() {
    if (_currentPosition?.speed != null) {
      return (_currentPosition!.speed * 3.6); // Convert m/s to km/h
    }
    return 0.0;
  }

  // Check if a point is within certain distance from current location
  bool isNearby(LatLng point, double radiusInMeters) {
    if (_currentPosition == null) return false;

    final currentPoint = LatLng(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
    );

    const Distance distance = Distance();
    final distanceInMeters = distance.as(LengthUnit.Meter, currentPoint, point);

    return distanceInMeters <= radiusInMeters;
  }

  // Dispose resources
  void dispose() {
    stopTracking();
    _pathPoints.clear();
  }
}
