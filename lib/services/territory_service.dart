import 'dart:math' as dart_math;
import 'package:latlong2/latlong.dart';
import 'grid_engine.dart';

/// Paper.io-style territory management service
class TerritoryService {
  final GridEngine gridEngine;

  // User's captured territory (grid cells)
  final Set<String> _territoryGridCells = {};

  // Current trail (when user is outside their territory)
  final List<LatLng> _currentTrail = [];

  // Territory polygons for rendering
  final List<List<LatLng>> _territoryPolygons = [];

  // Starting point for trail
  LatLng? _trailStartPoint;

  bool _isOutsideTerritory = false;

  TerritoryService(this.gridEngine);

  Set<String> get territoryGridCells => Set.unmodifiable(_territoryGridCells);
  List<LatLng> get currentTrail => List.unmodifiable(_currentTrail);
  List<List<LatLng>> get territoryPolygons =>
      List.unmodifiable(_territoryPolygons);
  bool get isOutsideTerritory => _isOutsideTerritory;
  bool get hasTerritory => _territoryGridCells.isNotEmpty;

  /// Initialize with starting territory (small circle around first position)
  void initializeTerritory(LatLng startPosition) {
    // Create initial territory (5x5 grid cells around start)
    final startGrid = gridEngine.toGridCoordinate(startPosition);
    final initialCells = <String>{};

    for (int dx = -2; dx <= 2; dx++) {
      for (int dy = -2; dy <= 2; dy++) {
        final coord = GridCoordinate(startGrid.x + dx, startGrid.y + dy);
        initialCells.add(gridEngine.getGridKey(coord));
      }
    }

    _territoryGridCells.addAll(initialCells);

    // Create polygon for initial territory
    final polygon = _createPolygonFromGridCells(initialCells);
    if (polygon.isNotEmpty) {
      _territoryPolygons.add(polygon);
    }
  }

  /// Update position and check if trail should start/end
  TerritoryUpdateResult updatePosition(LatLng newPosition) {
    final gridKey = gridEngine.getGridKey(
      gridEngine.toGridCoordinate(newPosition),
    );

    // Check if user is in their territory
    final isInTerritory = _territoryGridCells.contains(gridKey);

    if (!_isOutsideTerritory && !isInTerritory) {
      // User just left their territory - start trail
      _startTrail(newPosition);
      return TerritoryUpdateResult.trailStarted();
    } else if (_isOutsideTerritory && !isInTerritory) {
      // User is still outside - add to trail
      _addToTrail(newPosition);
      return TerritoryUpdateResult.trailExtended();
    } else if (_isOutsideTerritory && isInTerritory) {
      // User returned to territory - capture!
      _addToTrail(newPosition);
      return _captureTerritory();
    }

    return TerritoryUpdateResult.noChange();
  }

  /// Start a new trail
  void _startTrail(LatLng position) {
    _isOutsideTerritory = true;
    _trailStartPoint = _findClosestTerritoryPoint(position);
    _currentTrail.clear();

    if (_trailStartPoint != null) {
      _currentTrail.add(_trailStartPoint!);
    }
    _currentTrail.add(position);
  }

  /// Add point to current trail
  void _addToTrail(LatLng position) {
    // Avoid adding duplicate points
    if (_currentTrail.isEmpty ||
        _currentTrail.last.latitude != position.latitude ||
        _currentTrail.last.longitude != position.longitude) {
      _currentTrail.add(position);
    }
  }

  /// Capture territory when loop is closed
  TerritoryUpdateResult _captureTerritory() {
    if (_currentTrail.length < 3) {
      _cancelTrail();
      return TerritoryUpdateResult.trailCanceled();
    }

    // Close the loop
    final closedLoop = List<LatLng>.from(_currentTrail);

    // Find closest territory point to close the loop
    final endPoint = _findClosestTerritoryPoint(closedLoop.last);
    if (endPoint != null &&
        (closedLoop.last.latitude != endPoint.latitude ||
            closedLoop.last.longitude != endPoint.longitude)) {
      closedLoop.add(endPoint);
    }

    // Get all grid cells inside the closed loop
    final newCells = gridEngine.getGridCellsInPolygon(closedLoop);

    if (newCells.isEmpty) {
      _cancelTrail();
      return TerritoryUpdateResult.trailCanceled();
    }

    // Add new territory
    final beforeSize = _territoryGridCells.length;
    _territoryGridCells.addAll(newCells);
    final afterSize = _territoryGridCells.length;
    final capturedCells = afterSize - beforeSize;

    // Create new polygon for captured area
    _territoryPolygons.add(closedLoop);

    // Clear trail
    _currentTrail.clear();
    _isOutsideTerritory = false;
    _trailStartPoint = null;

    return TerritoryUpdateResult.territoryCaptured(
      capturedCells: capturedCells,
      totalCells: afterSize,
    );
  }

  /// Find closest point on territory boundary to given position
  LatLng? _findClosestTerritoryPoint(LatLng position) {
    if (_territoryGridCells.isEmpty) return null;

    LatLng? closest;
    double minDistance = double.infinity;

    // Get border cells of territory
    final borderCells = _getBorderCells();

    for (final cellKey in borderCells) {
      final coord = gridEngine.parseGridKey(cellKey);
      final cellCenter = gridEngine.toLatLng(coord);

      const Distance distance = Distance();
      final dist = distance.as(LengthUnit.Meter, position, cellCenter);

      if (dist < minDistance) {
        minDistance = dist;
        closest = cellCenter;
      }
    }

    return closest;
  }

  /// Get cells on the border of territory
  Set<String> _getBorderCells() {
    final border = <String>{};

    for (final cellKey in _territoryGridCells) {
      final coord = gridEngine.parseGridKey(cellKey);
      final neighbors = gridEngine.getNeighbors(coord);

      // If any neighbor is not in territory, this is a border cell
      for (final neighbor in neighbors) {
        final neighborKey = gridEngine.getGridKey(neighbor);
        if (!_territoryGridCells.contains(neighborKey)) {
          border.add(cellKey);
          break;
        }
      }
    }

    return border;
  }

  /// Cancel current trail
  void _cancelTrail() {
    _currentTrail.clear();
    _isOutsideTerritory = false;
    _trailStartPoint = null;
  }

  /// Create a polygon outline from grid cells
  List<LatLng> _createPolygonFromGridCells(Set<String> cells) {
    if (cells.isEmpty) return [];

    // Simple convex hull approach for initial territory
    final points = cells.map((key) {
      final coord = gridEngine.parseGridKey(key);
      return gridEngine.toLatLng(coord);
    }).toList();

    if (points.length < 3) return points;

    // Return convex hull
    return _convexHull(points);
  }

  /// Simple convex hull algorithm (Graham scan)
  List<LatLng> _convexHull(List<LatLng> points) {
    if (points.length < 3) return points;

    // Find bottom-most point
    LatLng bottom = points[0];
    for (final point in points) {
      if (point.latitude < bottom.latitude ||
          (point.latitude == bottom.latitude &&
              point.longitude < bottom.longitude)) {
        bottom = point;
      }
    }

    // Sort by polar angle
    final sorted = List<LatLng>.from(points);
    sorted.sort((a, b) {
      if (a == bottom) return -1;
      if (b == bottom) return 1;

      final angleA = _polarAngle(bottom, a);
      final angleB = _polarAngle(bottom, b);
      return angleA.compareTo(angleB);
    });

    // Build hull
    final hull = <LatLng>[sorted[0], sorted[1]];

    for (int i = 2; i < sorted.length; i++) {
      while (hull.length > 1 &&
          !_isLeftTurn(hull[hull.length - 2], hull.last, sorted[i])) {
        hull.removeLast();
      }
      hull.add(sorted[i]);
    }

    return hull;
  }

  double _polarAngle(LatLng origin, LatLng point) {
    final dx = point.longitude - origin.longitude;
    final dy = point.latitude - origin.latitude;
    return dart_math.atan2(dy, dx);
  }

  bool _isLeftTurn(LatLng a, LatLng b, LatLng c) {
    return ((b.longitude - a.longitude) * (c.latitude - a.latitude) -
            (b.latitude - a.latitude) * (c.longitude - a.longitude)) >
        0;
  }

  /// Calculate territory area in square meters
  double getTerritoryArea() {
    return gridEngine.calculateGridArea(_territoryGridCells);
  }

  /// Calculate points based on territory size
  int calculatePoints() {
    // 10 points per grid cell
    return _territoryGridCells.length * 10;
  }

  /// Reset all territory
  void reset() {
    _territoryGridCells.clear();
    _territoryPolygons.clear();
    _currentTrail.clear();
    _isOutsideTerritory = false;
    _trailStartPoint = null;
  }

  /// Load territory from saved data
  void loadTerritory(Set<String> savedCells) {
    _territoryGridCells.addAll(savedCells);

    // Recreate polygon
    if (_territoryGridCells.isNotEmpty) {
      final polygon = _createPolygonFromGridCells(_territoryGridCells);
      if (polygon.isNotEmpty) {
        _territoryPolygons.clear();
        _territoryPolygons.add(polygon);
      }
    }
  }
}

/// Result of territory update
class TerritoryUpdateResult {
  final TerritoryUpdateType type;
  final int? capturedCells;
  final int? totalCells;

  TerritoryUpdateResult._(this.type, {this.capturedCells, this.totalCells});

  factory TerritoryUpdateResult.noChange() =>
      TerritoryUpdateResult._(TerritoryUpdateType.noChange);

  factory TerritoryUpdateResult.trailStarted() =>
      TerritoryUpdateResult._(TerritoryUpdateType.trailStarted);

  factory TerritoryUpdateResult.trailExtended() =>
      TerritoryUpdateResult._(TerritoryUpdateType.trailExtended);

  factory TerritoryUpdateResult.trailCanceled() =>
      TerritoryUpdateResult._(TerritoryUpdateType.trailCanceled);

  factory TerritoryUpdateResult.territoryCaptured({
    required int capturedCells,
    required int totalCells,
  }) => TerritoryUpdateResult._(
    TerritoryUpdateType.territoryCaptured,
    capturedCells: capturedCells,
    totalCells: totalCells,
  );

  bool get isCapture => type == TerritoryUpdateType.territoryCaptured;
  bool get isTrailActive =>
      type == TerritoryUpdateType.trailStarted ||
      type == TerritoryUpdateType.trailExtended;
}

enum TerritoryUpdateType {
  noChange,
  trailStarted,
  trailExtended,
  trailCanceled,
  territoryCaptured,
}
