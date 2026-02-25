import 'package:latlong2/latlong.dart';
import 'dart:math' as math;

/// Converts GPS coordinates to grid coordinates for territory management
class GridEngine {
  // Grid cell size in degrees (smaller = more precise, but more memory)
  // ~0.0001 degrees ≈ 11 meters at equator
  static const double gridSize = 0.0001;

  // Reference bounds (can be dynamically calculated from user's region)
  double minLat;
  double maxLat;
  double minLng;
  double maxLng;

  GridEngine({
    this.minLat = 0.0,
    this.maxLat = 90.0,
    this.minLng = 0.0,
    this.maxLng = 180.0,
  });

  /// Convert GPS coordinate to grid coordinate
  GridCoordinate toGridCoordinate(LatLng point) {
    final x = ((point.longitude - minLng) / gridSize).floor();
    final y = ((point.latitude - minLat) / gridSize).floor();
    return GridCoordinate(x, y);
  }

  /// Convert grid coordinate back to GPS coordinate (center of cell)
  LatLng toLatLng(GridCoordinate coord) {
    final lng = minLng + (coord.x * gridSize) + (gridSize / 2);
    final lat = minLat + (coord.y * gridSize) + (gridSize / 2);
    return LatLng(lat, lng);
  }

  /// Convert list of GPS points to grid coordinates
  List<GridCoordinate> toGridPath(List<LatLng> points) {
    return points.map((point) => toGridCoordinate(point)).toList();
  }

  /// Get grid key for storage (string format)
  String getGridKey(GridCoordinate coord) {
    return '${coord.x}_${coord.y}';
  }

  /// Parse grid key back to coordinate
  GridCoordinate parseGridKey(String key) {
    final parts = key.split('_');
    return GridCoordinate(int.parse(parts[0]), int.parse(parts[1]));
  }

  /// Calculate approximate area of grid cells in square meters
  double calculateGridArea(Set<String> gridKeys) {
    // Each grid cell is approximately gridSize degrees x gridSize degrees
    // Convert to meters (rough approximation)
    final metersPerDegree = 111000.0; // At equator
    final cellAreaM2 =
        (gridSize * metersPerDegree) * (gridSize * metersPerDegree);
    return gridKeys.length * cellAreaM2;
  }

  /// Get all grid cells within a polygon
  Set<String> getGridCellsInPolygon(List<LatLng> polygon) {
    final Set<String> gridCells = {};

    if (polygon.length < 3) return gridCells;

    // Find bounding box
    double minPolygonLat = polygon.first.latitude;
    double maxPolygonLat = polygon.first.latitude;
    double minPolygonLng = polygon.first.longitude;
    double maxPolygonLng = polygon.first.longitude;

    for (final point in polygon) {
      minPolygonLat = math.min(minPolygonLat, point.latitude);
      maxPolygonLat = math.max(maxPolygonLat, point.latitude);
      minPolygonLng = math.min(minPolygonLng, point.longitude);
      maxPolygonLng = math.max(maxPolygonLng, point.longitude);
    }

    // Iterate through all grid cells in bounding box
    final minGridX = ((minPolygonLng - minLng) / gridSize).floor();
    final maxGridX = ((maxPolygonLng - minLng) / gridSize).ceil();
    final minGridY = ((minPolygonLat - minLat) / gridSize).floor();
    final maxGridY = ((maxPolygonLat - minLat) / gridSize).ceil();

    for (int x = minGridX; x <= maxGridX; x++) {
      for (int y = minGridY; y <= maxGridY; y++) {
        final cellCenter = toLatLng(GridCoordinate(x, y));
        if (_isPointInPolygon(cellCenter, polygon)) {
          gridCells.add(getGridKey(GridCoordinate(x, y)));
        }
      }
    }

    return gridCells;
  }

  /// Check if a point is inside a polygon (Ray casting algorithm)
  bool _isPointInPolygon(LatLng point, List<LatLng> polygon) {
    int intersectCount = 0;

    for (int i = 0; i < polygon.length; i++) {
      final v1 = polygon[i];
      final v2 = polygon[(i + 1) % polygon.length];

      if (_rayCastIntersect(point, v1, v2)) {
        intersectCount++;
      }
    }

    return (intersectCount % 2) == 1;
  }

  bool _rayCastIntersect(LatLng point, LatLng v1, LatLng v2) {
    if ((v1.latitude <= point.latitude && point.latitude < v2.latitude) ||
        (v2.latitude <= point.latitude && point.latitude < v1.latitude)) {
      final x =
          (point.latitude - v1.latitude) *
              (v2.longitude - v1.longitude) /
              (v2.latitude - v1.latitude) +
          v1.longitude;

      if (point.longitude < x) {
        return true;
      }
    }
    return false;
  }

  /// Get neighboring grid cells
  List<GridCoordinate> getNeighbors(GridCoordinate coord) {
    return [
      GridCoordinate(coord.x + 1, coord.y), // Right
      GridCoordinate(coord.x - 1, coord.y), // Left
      GridCoordinate(coord.x, coord.y + 1), // Up
      GridCoordinate(coord.x, coord.y - 1), // Down
      GridCoordinate(coord.x + 1, coord.y + 1), // Top-right
      GridCoordinate(coord.x + 1, coord.y - 1), // Bottom-right
      GridCoordinate(coord.x - 1, coord.y + 1), // Top-left
      GridCoordinate(coord.x - 1, coord.y - 1), // Bottom-left
    ];
  }

  /// Update bounds based on user's location
  void updateBounds(LatLng center, double radiusKm) {
    // Calculate approximate degree offset for radius
    final degreesPerKm = 1.0 / 111.0; // Rough approximation
    final offset = radiusKm * degreesPerKm;

    minLat = center.latitude - offset;
    maxLat = center.latitude + offset;
    minLng = center.longitude - offset;
    maxLng = center.longitude + offset;
  }
}

/// Grid coordinate class
class GridCoordinate {
  final int x;
  final int y;

  GridCoordinate(this.x, this.y);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GridCoordinate &&
          runtimeType == other.runtimeType &&
          x == other.x &&
          y == other.y;

  @override
  int get hashCode => x.hashCode ^ y.hashCode;

  @override
  String toString() => 'GridCoord($x, $y)';
}
