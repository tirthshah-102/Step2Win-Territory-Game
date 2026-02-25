import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../services/location_service.dart';
import '../services/grid_engine.dart';
import '../services/territory_service.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> with WidgetsBindingObserver {
  final LocationService _locationService = LocationService();
  late final GridEngine _gridEngine;
  late final TerritoryService _territoryService;
  final MapController _mapController = MapController();

  LatLng? _currentPosition;
  bool _isTracking = false;
  bool _isInitialized = false;
  String _statusMessage = '';
  int _points = 0;
  double _totalAreaM2 = 0.0;

  // Demo/Explanation data - showing how territory capture works
  bool _showDemoPath = true;
  List<LatLng> _demoPath = [];
  List<List<LatLng>> _demoTerritories = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeServices();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // Resume tracking when app comes to foreground
    if (state == AppLifecycleState.resumed && _isInitialized && !_isTracking) {
      _resumeTracking();
    } else if (state == AppLifecycleState.paused) {
      // Tracking continues in background, just mark the state
      // The OS will manage background location based on permissions
    }
  }

  Future<void> _resumeTracking() async {
    try {
      await _locationService.startTracking();
      setState(() {
        _isTracking = true;
        _statusMessage = 'Tracking resumed';
      });
    } catch (e) {
      setState(() {
        _statusMessage = 'Failed to resume tracking';
      });
    }
  }

  Future<void> _initializeServices() async {
    // Get initial position
    final position = await _locationService.getCurrentPosition();
    if (position == null) {
      setState(() {
        _statusMessage = 'Location permission required';
      });
      return;
    }

    final initialLatLng = LatLng(position.latitude, position.longitude);

    // Initialize grid engine with user's region
    _gridEngine = GridEngine();
    _gridEngine.updateBounds(initialLatLng, 5.0); // 5km radius

    // Initialize territory service
    _territoryService = TerritoryService(_gridEngine);
    _territoryService.initializeTerritory(initialLatLng);

    setState(() {
      _currentPosition = initialLatLng;
      _isInitialized = true;
      _points = _territoryService.calculatePoints();
      _totalAreaM2 = _territoryService.getTerritoryArea();
    });

    // Create demo path and territories for explanation
    _createDemoData(initialLatLng);

    // Center map on user
    _mapController.move(initialLatLng, 16.0);

    // Set up location callbacks
    _locationService.onLocationUpdate = _onLocationUpdate;

    // Auto-start tracking for real-time location updates
    try {
      await _locationService.startTracking();
      setState(() {
        _isTracking = true;
        _statusMessage = 'Real-time tracking active';
      });
    } catch (e) {
      setState(() {
        _statusMessage = 'Tracking unavailable: $e';
      });
    }
  }

  void _onLocationUpdate(LatLng newPosition) {
    setState(() {
      _currentPosition = newPosition;
    });

    // Update territory
    final result = _territoryService.updatePosition(newPosition);

    if (result.isCapture) {
      setState(() {
        _points = _territoryService.calculatePoints();
        _totalAreaM2 = _territoryService.getTerritoryArea();
        _statusMessage = 'Territory captured! +${result.capturedCells} cells';
      });

      // Show celebration
      _showCaptureDialog(result.capturedCells!);
    } else if (result.type == TerritoryUpdateType.trailStarted) {
      setState(() {
        _statusMessage = 'Trail started - return to capture!';
      });
    } else if (result.type == TerritoryUpdateType.trailExtended) {
      setState(() {
        _statusMessage = 'Extending trail...';
      });
    }

    // Move map to follow user
    _mapController.move(newPosition, _mapController.camera.zoom);
  }

  Future<void> _toggleTracking() async {
    if (_isTracking) {
      _locationService.stopTracking();
      setState(() {
        _isTracking = false;
        _statusMessage = 'Tracking stopped';
      });
    } else {
      try {
        await _locationService.startTracking();
        setState(() {
          _isTracking = true;
          _statusMessage = 'Tracking started';
        });
      } catch (e) {
        setState(() {
          _statusMessage = 'Failed to start tracking: $e';
        });
      }
    }
  }

  void _showCaptureDialog(int capturedCells) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.celebration, color: Colors.amber, size: 32),
            SizedBox(width: 12),
            Text('Territory Captured!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '+$capturedCells',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6C5CE7),
              ),
            ),
            const Text('New cells captured!'),
            const SizedBox(height: 16),
            Text(
              'Total Area: ${(_totalAreaM2 / 1000).toStringAsFixed(1)} km²',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Awesome!'),
          ),
        ],
      ),
    );
  }

  void _createDemoData(LatLng center) {
    // Create a demo walking path showing territory capture
    // Path forms a loop that demonstrates boundary capture
    _demoPath = [
      LatLng(center.latitude + 0.001, center.longitude - 0.001),
      LatLng(center.latitude + 0.002, center.longitude - 0.001),
      LatLng(center.latitude + 0.003, center.longitude),
      LatLng(center.latitude + 0.003, center.longitude + 0.001),
      LatLng(center.latitude + 0.002, center.longitude + 0.002),
      LatLng(center.latitude + 0.001, center.longitude + 0.002),
      LatLng(center.latitude + 0.001, center.longitude - 0.001), // Close loop
    ];

    // Create demo territory areas
    // Territory 1 - Small captured area (North)
    _demoTerritories.add([
      LatLng(center.latitude - 0.001, center.longitude - 0.0005),
      LatLng(center.latitude - 0.001, center.longitude + 0.0005),
      LatLng(center.latitude - 0.0015, center.longitude + 0.0005),
      LatLng(center.latitude - 0.0015, center.longitude - 0.0005),
    ]);

    // Territory 2 - Medium captured area (South)
    _demoTerritories.add([
      LatLng(center.latitude - 0.002, center.longitude - 0.001),
      LatLng(center.latitude - 0.002, center.longitude + 0.001),
      LatLng(center.latitude - 0.003, center.longitude + 0.001),
      LatLng(center.latitude - 0.003, center.longitude - 0.001),
    ]);

    // Territory 3 - Large area showing successful capture (West)
    _demoTerritories.add([
      LatLng(center.latitude - 0.0005, center.longitude - 0.003),
      LatLng(center.latitude + 0.0005, center.longitude - 0.003),
      LatLng(center.latitude + 0.0005, center.longitude - 0.002),
      LatLng(center.latitude - 0.0005, center.longitude - 0.002),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(_statusMessage),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: Stack(
        children: [
          // Map
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _currentPosition!,
              initialZoom: 16.0,
              minZoom: 12.0,
              maxZoom: 19.0,
            ),
            children: [
              // Map tiles
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.step2win.app',
              ),

              // Demo territories (for explanation) - shown in light purple
              if (_showDemoPath)
                ..._demoTerritories.map(
                  (territory) => PolygonLayer(
                    polygons: [
                      Polygon(
                        points: territory,
                        color: const Color(0xFF9B59B6).withOpacity(0.25),
                        borderColor: const Color(0xFF9B59B6),
                        borderStrokeWidth: 2.0,
                        isFilled: true,
                      ),
                    ],
                  ),
                ),

              // User's territory polygons
              ..._buildTerritoryLayers(),

              // Demo walking path (for explanation) - shown in orange
              if (_showDemoPath && _demoPath.isNotEmpty)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: _demoPath,
                      color: const Color(0xFFFF8C42),
                      strokeWidth: 4.0,
                      borderColor: Colors.white,
                      borderStrokeWidth: 2.0,
                      isDotted: true,
                    ),
                  ],
                ),

              // Current trail (if user is outside territory)
              if (_territoryService.currentTrail.isNotEmpty)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: _territoryService.currentTrail,
                      color: const Color(0xFF00D4FF),
                      strokeWidth: 4.0,
                      borderColor: Colors.white,
                      borderStrokeWidth: 2.0,
                    ),
                  ],
                ),

              // User marker
              if (_currentPosition != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _currentPosition!,
                      width: 40,
                      height: 40,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.5),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),

              // Demo explanation markers
              if (_showDemoPath && _currentPosition != null)
                MarkerLayer(
                  markers: [
                    // Demo path label
                    Marker(
                      point: _demoPath.isNotEmpty
                          ? _demoPath[3]
                          : _currentPosition!,
                      width: 140,
                      height: 60,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF8C42),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '🚶 Demo Path',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Walk to Capture',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Territory area label
                    if (_demoTerritories.isNotEmpty)
                      Marker(
                        point: _demoTerritories[0][0],
                        width: 120,
                        height: 50,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF9B59B6),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '🏆 Territory',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Captured Area',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
            ],
          ),

          // Stats overlay
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            left: 16,
            right: 16,
            child: _buildStatsPanel(),
          ),

          // Status message
          if (_statusMessage.isNotEmpty)
            Positioned(
              top: MediaQuery.of(context).padding.top + 120,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _statusMessage,
                  style: const TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

          // Demo explanation panel
          if (_showDemoPath)
            Positioned(
              top: MediaQuery.of(context).padding.top + 180,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.info, color: Color(0xFF6C5CE7), size: 20),
                        SizedBox(width: 8),
                        Text(
                          'How Territory Capture Works:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _buildLegendItem(
                      const Color(0xFFFF8C42),
                      'Orange Dotted Line',
                      'Example walking path',
                    ),
                    const SizedBox(height: 4),
                    _buildLegendItem(
                      const Color(0xFF9B59B6),
                      'Purple Areas',
                      'Demo captured territories',
                    ),
                    const SizedBox(height: 4),
                    _buildLegendItem(
                      const Color(0xFF6C5CE7),
                      'Your Purple Areas',
                      'Your actual captured zones',
                    ),
                  ],
                ),
              ),
            ),

          // Control buttons
          Positioned(
            bottom: 32,
            left: 16,
            right: 16,
            child: _buildControlButtons(),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsPanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
            Icons.stars,
            _points.toString(),
            'Points',
            const Color(0xFFFDCB6E),
          ),
          _buildStatItem(
            Icons.map,
            (_totalAreaM2 / 1000000).toStringAsFixed(2),
            'km²',
            const Color(0xFF6C5CE7),
          ),
          _buildStatItem(
            Icons.grid_on,
            _territoryService.territoryGridCells.length.toString(),
            'Cells',
            const Color(0xFF00B894),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    IconData icon,
    String value,
    String label,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  Widget _buildLegendItem(Color color, String title, String description) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color.withOpacity(0.3),
            border: Border.all(color: color, width: 2),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                description,
                style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildControlButtons() {
    return Row(
      children: [
        // Center on user button
        FloatingActionButton(
          heroTag: 'center',
          onPressed: () {
            if (_currentPosition != null) {
              _mapController.move(_currentPosition!, 16.0);
            }
          },
          backgroundColor: Colors.white,
          child: const Icon(Icons.my_location, color: Color(0xFF6C5CE7)),
        ),
        const SizedBox(width: 12),
        // Toggle demo path button
        FloatingActionButton(
          heroTag: 'demo',
          mini: true,
          onPressed: () {
            setState(() {
              _showDemoPath = !_showDemoPath;
            });
          },
          backgroundColor: _showDemoPath
              ? const Color(0xFFFF8C42)
              : Colors.white,
          child: Icon(
            Icons.info_outline,
            color: _showDemoPath ? Colors.white : const Color(0xFFFF8C42),
          ),
        ),
        const SizedBox(width: 12),
        // Start/Stop tracking button
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _toggleTracking,
            style: ElevatedButton.styleFrom(
              backgroundColor: _isTracking
                  ? const Color(0xFFFF6B6B)
                  : const Color(0xFF00B894),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 4,
            ),
            icon: Icon(_isTracking ? Icons.stop : Icons.play_arrow, size: 28),
            label: Text(
              _isTracking ? 'Stop Walking' : 'Start Walking',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildTerritoryLayers() {
    final layers = <Widget>[];

    for (final polygon in _territoryService.territoryPolygons) {
      layers.add(
        PolygonLayer(
          polygons: [
            Polygon(
              points: polygon,
              color: const Color(0xFF6C5CE7).withOpacity(0.3),
              borderColor: const Color(0xFF6C5CE7),
              borderStrokeWidth: 3.0,
              isFilled: true,
            ),
          ],
        ),
      );
    }

    return layers;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _locationService.dispose();
    super.dispose();
  }
}
