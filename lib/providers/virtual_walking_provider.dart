import 'package:flutter/material.dart';
import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:pedometer/pedometer.dart';
import '../models/walking_session.dart';

class VirtualWalkingProvider extends ChangeNotifier {
  StreamSubscription<Position>? _positionStream;
  StreamSubscription<StepCount>? _stepCountStream;
  Timer? _updateTimer;
  WalkingSession? _currentSession;

  bool _isWalking = false;
  double _currentDistance = 0.0; // in km
  int _earnedPoints = 0;
  DateTime? _startTime;
  Duration _elapsedTime = Duration.zero;

  // GPS tracking
  Position? _lastPosition;
  Position? _currentPosition;
  final List<Position> _pathPoints = [];
  double _currentSpeed = 0.0; // m/s

  // Step tracking
  int _stepCount = 0;
  int _initialStepCount = 0;

  // Permission status
  String _statusMessage = '';

  // Getters
  bool get isWalking => _isWalking;
  double get currentDistance => _currentDistance;
  int get earnedPoints => _earnedPoints;
  Duration get elapsedTime => _elapsedTime;
  WalkingSession? get currentSession => _currentSession;
  Position? get currentPosition => _currentPosition;
  List<Position> get pathPoints => _pathPoints;
  double get currentSpeed => _currentSpeed; // in m/s
  double get currentSpeedKmh => _currentSpeed * 3.6; // in km/h
  int get stepCount => _stepCount - _initialStepCount;
  String get statusMessage => _statusMessage;

  // Check and request location permissions
  Future<bool> _checkPermissions() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _statusMessage = 'Location services are disabled';
      notifyListeners();
      return false;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _statusMessage = 'Location permissions are denied';
        notifyListeners();
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _statusMessage = 'Location permissions are permanently denied';
      notifyListeners();
      return false;
    }

    return true;
  }

  // Start GPS tracking
  Future<void> startWalking() async {
    // Check permissions first
    bool hasPermission = await _checkPermissions();
    if (!hasPermission) {
      return;
    }

    _isWalking = true;
    _currentDistance = 0.0;
    _earnedPoints = 0;
    _startTime = DateTime.now();
    _elapsedTime = Duration.zero;
    _pathPoints.clear();
    _lastPosition = null;
    _currentPosition = null;
    _statusMessage = 'Starting GPS tracking...';
    notifyListeners();

    _currentSession = WalkingSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: 'current_user',
      startTime: DateTime.now(),
    );

    // Start GPS position tracking
    const locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 5, // Update every 5 meters
    );

    _positionStream =
        Geolocator.getPositionStream(locationSettings: locationSettings).listen(
          (Position position) {
            _onLocationUpdate(position);
          },
          onError: (error) {
            _statusMessage = 'GPS Error: $error';
            notifyListeners();
          },
        );

    // Start step counter
    _initStepCounter();

    // Update timer for elapsed time
    _updateTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _elapsedTime = DateTime.now().difference(_startTime!);
      notifyListeners();
    });

    _statusMessage = 'Tracking your walk...';
    notifyListeners();
  }

  // Initialize step counter
  void _initStepCounter() {
    try {
      _stepCountStream = Pedometer.stepCountStream.listen(
        (StepCount event) {
          if (_initialStepCount == 0) {
            _initialStepCount = event.steps;
          }
          _stepCount = event.steps;
          notifyListeners();
        },
        onError: (error) {
          _statusMessage = 'Step Counter Error: $error';
          notifyListeners();
        },
      );
    } catch (e) {
      _statusMessage = 'Step counter not available';
      // Continue without step counter
    }
  }

  // Handle GPS location updates
  void _onLocationUpdate(Position position) {
    _currentPosition = position;
    _currentSpeed = position.speed;
    _pathPoints.add(position);

    // Calculate distance from last position
    if (_lastPosition != null) {
      double distance = Geolocator.distanceBetween(
        _lastPosition!.latitude,
        _lastPosition!.longitude,
        position.latitude,
        position.longitude,
      );

      // Add distance in kilometers
      _currentDistance += distance / 1000;

      // Calculate points (10 points per km)
      _earnedPoints = (_currentDistance * 10).round();
    }

    _lastPosition = position;
    _statusMessage = 'Walking... ${_currentDistance.toStringAsFixed(2)} km';
    notifyListeners();
  }

  // Stop walking
  Future<void> stopWalking() async {
    _isWalking = false;

    // Cancel all streams
    await _positionStream?.cancel();
    _positionStream = null;

    await _stepCountStream?.cancel();
    _stepCountStream = null;

    _updateTimer?.cancel();
    _updateTimer = null;

    if (_currentSession != null) {
      _currentSession = _currentSession!.copyWith(
        endTime: DateTime.now(),
        distanceCovered: _currentDistance,
        pointsEarned: _earnedPoints,
        isActive: false,
      );
    }

    _statusMessage = 'Walk completed!';
    notifyListeners();
  }

  // Reset session
  void reset() {
    _positionStream?.cancel();
    _positionStream = null;
    _stepCountStream?.cancel();
    _stepCountStream = null;
    _updateTimer?.cancel();
    _updateTimer = null;

    _isWalking = false;
    _currentDistance = 0.0;
    _earnedPoints = 0;
    _startTime = null;
    _elapsedTime = Duration.zero;
    _currentSession = null;
    _pathPoints.clear();
    _lastPosition = null;
    _currentPosition = null;
    _currentSpeed = 0.0;
    _stepCount = 0;
    _initialStepCount = 0;
    _statusMessage = '';

    notifyListeners();
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    _stepCountStream?.cancel();
    _updateTimer?.cancel();
    super.dispose();
  }
}
