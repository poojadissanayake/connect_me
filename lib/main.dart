import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:math';
import 'history_screen.dart';

void main() {
  runApp(const ConnectMeApp());
}

class ConnectMeApp extends StatelessWidget {
  const ConnectMeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ConnectMe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0057FF)),
        useMaterial3: true,
      ),
      routes: {'/history': (context) => const HistoryScreen()},
      home: const HomeScreen(),
    );
  }
}

// Each speed test result is stored as this simple data class
class SpeedResult {
  final double download;
  final double upload;
  final int ping;
  final DateTime timestamp;

  SpeedResult({
    required this.download,
    required this.upload,
    required this.ping,
    required this.timestamp,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // --- Connectivity state ---
  String _connectionStatus = 'Connected';
  String _connectionType = 'WiFi';
  Color _statusColor = const Color(0xFF00C853);
  IconData _statusIcon = Icons.wifi;

  // --- Speed test state ---
  bool _isTesting = false;
  String _testPhase = '';
  double _progress = 0.0;
  SpeedResult? _lastResult;
  final List<SpeedResult> _history = [];

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      _listenToConnectivity();
    }
  }

  void _listenToConnectivity() {
    Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> results,
    ) {
      _updateStatus(results.first);
    });
    Connectivity().checkConnectivity().then((results) {
      _updateStatus(results.first);
    });
  }

  void _updateStatus(ConnectivityResult result) {
    setState(() {
      switch (result) {
        case ConnectivityResult.wifi:
          _connectionStatus = 'Connected';
          _connectionType = 'WiFi';
          _statusColor = const Color(0xFF00C853);
          _statusIcon = Icons.wifi;
          break;
        case ConnectivityResult.mobile:
          _connectionStatus = 'Connected';
          _connectionType = 'Mobile Data';
          _statusColor = const Color(0xFF00C853);
          _statusIcon = Icons.signal_cellular_alt;
          break;
        case ConnectivityResult.none:
          _connectionStatus = 'Offline';
          _connectionType = 'No connection';
          _statusColor = const Color(0xFFE53935);
          _statusIcon = Icons.wifi_off;
          break;
        default:
          _connectionStatus = 'Unknown';
          _connectionType = '';
          _statusColor = Colors.grey;
          _statusIcon = Icons.device_unknown;
      }
    });
  }

  // async/await in action — this is a key concept
  Future<void> _runSpeedTest() async {
    setState(() {
      _isTesting = true;
      _progress = 0.0;
      _testPhase = 'Testing ping...';
      _lastResult = null;
    });

    // Simulate ping test
    await Future.delayed(const Duration(milliseconds: 800));
    setState(() {
      _progress = 0.33;
      _testPhase = 'Testing download...';
    });

    // Simulate download test
    await Future.delayed(const Duration(milliseconds: 1200));
    setState(() {
      _progress = 0.66;
      _testPhase = 'Testing upload...';
    });

    // Simulate upload test
    await Future.delayed(const Duration(milliseconds: 1000));
    setState(() {
      _progress = 1.0;
      _testPhase = 'Complete!';
    });

    // Generate realistic random results
    final random = Random();
    final result = SpeedResult(
      download: 50 + random.nextDouble() * 450,
      upload: 20 + random.nextDouble() * 180,
      ping: 5 + random.nextInt(40),
      timestamp: DateTime.now(),
    );

    await Future.delayed(const Duration(milliseconds: 400));

    setState(() {
      _isTesting = false;
      _lastResult = result;
      _history.insert(0, result);
      _testPhase = '';
      _progress = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0057FF),
        title: const Text(
          'ConnectMe',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white),
            onPressed: () {
              Navigator.pushNamed(context, '/history', arguments: _history);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            _buildStatusCard(),
            const SizedBox(height: 20),
            _buildSpeedTestCard(),
            if (_lastResult != null) ...[
              const SizedBox(height: 20),
              _buildResultCard(_lastResult!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(_statusIcon, size: 36, color: _statusColor),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _connectionStatus,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _statusColor,
                ),
              ),
              Text(
                _connectionType,
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSpeedTestCard() {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Speed Test',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0057FF),
            ),
          ),
          const SizedBox(height: 24),

          // AnimatedContainer — smoothly animates height & color changes
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            height: _isTesting ? 12 : 0,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: _progress,
                backgroundColor: Colors.grey.shade200,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFF0057FF),
                ),
                minHeight: 12,
              ),
            ),
          ),

          if (_isTesting) ...[
            const SizedBox(height: 12),
            Text(
              _testPhase,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 16),
          ],

          if (!_isTesting) const SizedBox(height: 8),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: _isTesting ? null : _runSpeedTest,
              icon: const Icon(Icons.speed),
              label: Text(
                _isTesting ? 'Running...' : 'Run Speed Test',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0057FF),
                foregroundColor: Colors.white,
                disabledBackgroundColor: Colors.grey.shade300,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultCard(SpeedResult result) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Latest Result',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0057FF),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildMetric(
                Icons.download,
                'Download',
                '${result.download.toStringAsFixed(1)} Mbps',
              ),
              _buildMetric(
                Icons.upload,
                'Upload',
                '${result.upload.toStringAsFixed(1)} Mbps',
              ),
              _buildMetric(Icons.timer, 'Ping', '${result.ping} ms'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetric(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF0057FF), size: 28),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}
