import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/theme.dart';

class ConnectionButton extends StatefulWidget {
  final bool isConnected;
  final bool isConnecting;
  final VoidCallback onPressed;

  const ConnectionButton({
    super.key,
    required this.isConnected,
    required this.isConnecting,
    required this.onPressed,
  });

  @override
  State<ConnectionButton> createState() => _ConnectionButtonState();
}

class _ConnectionButtonState extends State<ConnectionButton>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _scaleController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void didUpdateWidget(ConnectionButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    if (widget.isConnecting && !oldWidget.isConnecting) {
      _rotationController.repeat();
      _scaleController.forward();
    } else if (!widget.isConnecting && oldWidget.isConnecting) {
      _rotationController.stop();
      _scaleController.reverse();
    }
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.isConnecting ? null : widget.onPressed,
      child: AnimatedBuilder(
        animation: _scaleController,
        builder: (context, child) {
          return Transform.scale(
            scale: 1.0 + (_scaleController.value * 0.1),
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: _getButtonGradient(),
                boxShadow: [
                  BoxShadow(
                    color: _getButtonColor().withOpacity(0.4),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(60),
                  onTap: widget.isConnecting ? null : widget.onPressed,
                  child: Center(
                    child: _buildButtonContent(),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildButtonContent() {
    if (widget.isConnecting) {
      return AnimatedBuilder(
        animation: _rotationController,
        builder: (context, child) {
          return Transform.rotate(
            angle: _rotationController.value * 2 * 3.14159,
            child: const Icon(
              Icons.vpn_key,
              size: 40,
              color: Colors.white,
            ),
          );
        },
      );
    } else if (widget.isConnected) {
      return const Icon(
        Icons.check,
        size: 40,
        color: Colors.white,
      ).animate().scale(duration: 300.ms);
    } else {
      return const Icon(
        Icons.power_settings_new,
        size: 40,
        color: Colors.white,
      );
    }
  }

  LinearGradient _getButtonGradient() {
    if (widget.isConnecting) {
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppTheme.warningColor, Color(0xFFD97706)],
      );
    } else if (widget.isConnected) {
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppTheme.successColor, Color(0xFF059669)],
      );
    } else {
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
      );
    }
  }

  Color _getButtonColor() {
    if (widget.isConnecting) {
      return AppTheme.warningColor;
    } else if (widget.isConnected) {
      return AppTheme.successColor;
    } else {
      return AppTheme.primaryColor;
    }
  }
}
