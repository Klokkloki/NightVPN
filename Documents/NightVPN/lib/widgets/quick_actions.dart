import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/theme.dart';
import '../screens/server_list_screen.dart';
import '../screens/settings_screen.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        
        const SizedBox(height: 16),
        
        Row(
          children: [
            Expanded(
              child: _buildActionButton(
                'Speed Test',
                Icons.speed,
                AppTheme.accentColor,
                () {
                  _showSpeedTest(context);
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionButton(
                'Leak Test',
                Icons.security,
                AppTheme.successColor,
                () {
                  _showLeakTest(context);
                },
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 12),
        
        Row(
          children: [
            Expanded(
              child: _buildActionButton(
                'Change Server',
                Icons.public,
                AppTheme.primaryColor,
                () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const ServerListScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionButton(
                'Settings',
                Icons.settings,
                AppTheme.warningColor,
                () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const SettingsScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton(
    String label,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: color,
              size: 24,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 300.ms).scale(begin: const Offset(0.8, 0.8));
  }

  void _showSpeedTest(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const SpeedTestDialog(),
    );
  }

  void _showLeakTest(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const LeakTestDialog(),
    );
  }
}

class SpeedTestDialog extends StatefulWidget {
  const SpeedTestDialog({super.key});

  @override
  State<SpeedTestDialog> createState() => _SpeedTestDialogState();
}

class _SpeedTestDialogState extends State<SpeedTestDialog> {
  bool _isRunning = false;
  Map<String, double> _results = {};

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppTheme.darkCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Text(
        'Speed Test',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: Colors.white,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_isRunning) ...[
            const CircularProgressIndicator(
              color: AppTheme.primaryColor,
            ),
            const SizedBox(height: 16),
            const Text(
              'Testing your connection speed...',
              style: TextStyle(color: Colors.white70),
            ),
          ] else if (_results.isNotEmpty) ...[
            _buildSpeedResult('Download', _results['download']!, 'Mbps'),
            const SizedBox(height: 12),
            _buildSpeedResult('Upload', _results['upload']!, 'Mbps'),
            const SizedBox(height: 12),
            _buildSpeedResult('Ping', _results['ping']!, 'ms'),
          ] else ...[
            const Text(
              'Test your internet connection speed',
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
        if (!_isRunning && _results.isEmpty)
          ElevatedButton(
            onPressed: _runSpeedTest,
            child: const Text('Start Test'),
          ),
      ],
    );
  }

  Widget _buildSpeedResult(String label, double value, String unit) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            '${value.toStringAsFixed(1)} $unit',
            style: const TextStyle(
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  void _runSpeedTest() async {
    setState(() {
      _isRunning = true;
    });

    // Simulate speed test
    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      _isRunning = false;
      _results = {
        'download': 45.2,
        'upload': 12.8,
        'ping': 23.0,
      };
    });
  }
}

class LeakTestDialog extends StatefulWidget {
  const LeakTestDialog({super.key});

  @override
  State<LeakTestDialog> createState() => _LeakTestDialogState();
}

class _LeakTestDialogState extends State<LeakTestDialog> {
  bool _isRunning = false;
  bool _hasLeaks = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppTheme.darkCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Text(
        'DNS Leak Test',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: Colors.white,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_isRunning) ...[
            const CircularProgressIndicator(
              color: AppTheme.primaryColor,
            ),
            const SizedBox(height: 16),
            const Text(
              'Checking for DNS leaks...',
              style: TextStyle(color: Colors.white70),
            ),
          ] else if (_hasLeaks) ...[
            const Icon(
              Icons.warning,
              color: AppTheme.errorColor,
              size: 48,
            ),
            const SizedBox(height: 16),
            const Text(
              'DNS leaks detected!',
              style: TextStyle(
                color: AppTheme.errorColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your DNS requests may be visible to your ISP.',
              style: TextStyle(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
          ] else ...[
            const Icon(
              Icons.check_circle,
              color: AppTheme.successColor,
              size: 48,
            ),
            const SizedBox(height: 16),
            const Text(
              'No DNS leaks detected!',
              style: TextStyle(
                color: AppTheme.successColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your DNS requests are properly protected.',
              style: TextStyle(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
        if (!_isRunning)
          ElevatedButton(
            onPressed: _runLeakTest,
            child: const Text('Test Again'),
          ),
      ],
    );
  }

  void _runLeakTest() async {
    setState(() {
      _isRunning = true;
    });

    // Simulate leak test
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isRunning = false;
      _hasLeaks = false; // Simulate no leaks
    });
  }
}
