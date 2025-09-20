import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../core/theme.dart';
import '../services/android_vpn_service.dart';
import '../services/real_server_service.dart';
import '../models/vpn_connection.dart';
import '../widgets/connection_button.dart';
import '../widgets/server_card.dart';
import '../widgets/stats_widget.dart';
import '../widgets/quick_actions.dart';
import 'server_list_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    
    _rotationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.darkGradient,
        ),
        child: SafeArea(
          child: Consumer2<AndroidVpnService, RealServerService>(
            builder: (context, vpnService, serverService, child) {
              return CustomScrollView(
                slivers: [
                  // App Bar
                  SliverAppBar(
                    expandedHeight: 120,
                    floating: false,
                    pinned: true,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    flexibleSpace: FlexibleSpaceBar(
                      title: Text(
                        l10n.appTitle,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      centerTitle: true,
                    ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SettingsScreen(),
                ),
              );
            },
          ),
        ],
                  ),

                  // Connection Status Section
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          // Connection Button
                          _buildConnectionSection(vpnService, serverService),
                          
                          const SizedBox(height: 30),
                          
                          // Current Server Info
                          if (vpnService.selectedServer != null)
                            _buildCurrentServerInfo(vpnService.selectedServer!),
                          
                          const SizedBox(height: 30),
                          
                          // Stats Widget
                          if (vpnService.isConnected)
                            _buildStatsSection(vpnService),
                          
                          const SizedBox(height: 30),
                          
                          // Quick Actions
                          _buildQuickActions(),
                        ],
                      ),
                    ),
                  ),

                  // Server List
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                        Text(
                          l10n.availableServers,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const ServerListScreen(),
                                ),
                              );
                            },
                            child: Text(
                              l10n.viewAll,
                              style: const TextStyle(color: AppTheme.primaryColor),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Server Cards
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          if (index >= serverService.servers.length) return null;
                          final server = serverService.servers[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: ServerCard(
                              server: server,
                              isSelected: vpnService.selectedServer?.id == server.id,
                              onTap: () {
                                vpnService.connect(server);
                              },
                            ),
                          );
                        },
                        childCount: serverService.servers.length > 3 ? 3 : serverService.servers.length,
                      ),
                    ),
                  ),

                  const SliverToBoxAdapter(
                    child: SizedBox(height: 100),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildConnectionSection(AndroidVpnService vpnService, RealServerService serverService) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Connection Status
          Text(
            vpnService.isConnected ? l10n.connected : l10n.disconnected,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: vpnService.isConnected ? AppTheme.successColor : Colors.white70,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Connection Button
          AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              return Transform.scale(
                scale: vpnService.isConnected ? 1.0 + (_pulseController.value * 0.1) : 1.0,
                child: ConnectionButton(
                  isConnected: vpnService.isConnected,
                  isConnecting: vpnService.isConnecting,
                  onPressed: () async {
                    if (vpnService.isConnected) {
                      await vpnService.disconnect();
                    } else {
                      final server = serverService.recommendedServer ?? serverService.servers.first;
                      await vpnService.connect(server);
                    }
                  },
                ),
              );
            },
          ),
          
          const SizedBox(height: 20),
          
          // Connection Info
          if (vpnService.isConnected && vpnService.currentConnection != null)
            _buildConnectionInfo(vpnService.currentConnection!),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.3, end: 0);
  }

  Widget _buildCurrentServerInfo(server) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Text(
            server.flagEmoji,
            style: const TextStyle(fontSize: 32),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  server.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${server.city}, ${server.country}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${server.ping}ms',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppTheme.successColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '${server.load.toStringAsFixed(0)}% load',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms, delay: 200.ms).slideX(begin: 0.3, end: 0);
  }

  Widget _buildStatsSection(AndroidVpnService vpnService) {
    return StatsWidget(
      connection: vpnService.currentConnection!,
    ).animate().fadeIn(duration: 600.ms, delay: 400.ms).slideY(begin: 0.3, end: 0);
  }

  Widget _buildQuickActions() {
    return QuickActions().animate().fadeIn(duration: 600.ms, delay: 600.ms).slideY(begin: 0.3, end: 0);
  }

  Widget _buildConnectionInfo(VpnConnection connection) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildInfoItem(
              'Duration',
              _formatDuration(connection.connectionDuration),
              Icons.access_time,
            ),
            _buildInfoItem(
              'Protocol',
              connection.protocol,
              Icons.security,
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildInfoItem(
              'Download',
              connection.formattedBytesReceived,
              Icons.download,
            ),
            _buildInfoItem(
              'Upload',
              connection.formattedBytesSent,
              Icons.upload,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppTheme.primaryColor,
          size: 20,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  String _formatDuration(Duration? duration) {
    if (duration == null) return '0:00';
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes}:${seconds.toString().padLeft(2, '0')}';
  }
}
