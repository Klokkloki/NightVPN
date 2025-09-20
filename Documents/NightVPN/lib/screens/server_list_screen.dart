import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../services/android_vpn_service.dart';
import '../services/real_server_service.dart';
import '../models/vpn_server.dart';
import '../widgets/server_card.dart';

class ServerListScreen extends StatefulWidget {
  const ServerListScreen({super.key});

  @override
  State<ServerListScreen> createState() => _ServerListScreenState();
}

class _ServerListScreenState extends State<ServerListScreen> {
  String _selectedFilter = 'All';
  String _selectedProtocol = 'All';
  bool _showPremiumOnly = false;

  final List<String> _filters = ['All', 'Recommended', 'Fastest', 'Premium'];
  final List<String> _protocols = ['All', 'WireGuard', 'OpenVPN', 'IKEv2'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Select Server',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () {
              context.read<RealServerService>().fetchServers();
            },
          ),
        ],
      ),
      body: Consumer2<AndroidVpnService, RealServerService>(
        builder: (context, vpnService, serverService, child) {
          final filteredServers = _getFilteredServers(serverService.servers);
          
          return Column(
            children: [
              // Filters
              _buildFilters(),
              
              // Server List
              Expanded(
                child: serverService.isLoading
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: AppTheme.primaryColor,
                        ),
                      )
                    : filteredServers.isEmpty
                        ? _buildEmptyState()
                        : ListView.builder(
                            padding: const EdgeInsets.all(20),
                            itemCount: filteredServers.length,
                            itemBuilder: (context, index) {
                              final server = filteredServers[index];
                              final isSelected = vpnService.selectedServer?.id == server.id;
                              
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: ServerCard(
                                  server: server,
                                  isSelected: isSelected,
                                  onTap: () {
                                    vpnService.connect(server);
                                    Navigator.of(context).pop();
                                  },
                                ),
                              ).animate(delay: (index * 100).ms)
                                  .fadeIn(duration: 300.ms)
                                  .slideX(begin: 0.3, end: 0);
                            },
                          ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFilters() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Country Filter
          Row(
            children: [
              Expanded(
                child: _buildFilterChips(_filters, _selectedFilter, (value) {
                  setState(() {
                    _selectedFilter = value;
                  });
                }),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Protocol Filter
          Row(
            children: [
              Expanded(
                child: _buildFilterChips(_protocols, _selectedProtocol, (value) {
                  setState(() {
                    _selectedProtocol = value;
                  });
                }),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Premium Toggle
          Row(
            children: [
              const Text(
                'Premium Only',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Switch(
                value: _showPremiumOnly,
                onChanged: (value) {
                  setState(() {
                    _showPremiumOnly = value;
                  });
                },
                activeColor: AppTheme.primaryColor,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips(
    List<String> options,
    String selected,
    ValueChanged<String> onChanged,
  ) {
    return Wrap(
      spacing: 8,
      children: options.map((option) {
        final isSelected = option == selected;
        return GestureDetector(
          onTap: () => onChanged(option),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected 
                  ? AppTheme.primaryColor 
                  : Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected 
                    ? AppTheme.primaryColor 
                    : Colors.white.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Text(
              option,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.white70,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                fontSize: 12,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.public_off,
            size: 64,
            color: Colors.white.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'No servers found',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your filters',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white54,
            ),
          ),
        ],
      ),
    );
  }

  List<VpnServer> _getFilteredServers(List<VpnServer> servers) {
    List<VpnServer> filtered = List.from(servers);

    // Filter by type
    switch (_selectedFilter) {
      case 'Recommended':
        filtered = filtered.where((server) => server.isRecommended).toList();
        break;
      case 'Fastest':
        filtered.sort((a, b) => a.ping.compareTo(b.ping));
        break;
      case 'Premium':
        filtered = filtered.where((server) => server.isPremium).toList();
        break;
    }

    // Filter by protocol
    if (_selectedProtocol != 'All') {
      filtered = filtered.where((server) => server.protocol == _selectedProtocol).toList();
    }

    // Filter by premium
    if (_showPremiumOnly) {
      filtered = filtered.where((server) => server.isPremium).toList();
    }

    return filtered;
  }
}
