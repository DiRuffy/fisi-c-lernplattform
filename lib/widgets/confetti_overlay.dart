import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

class ConfettiBurstOverlay extends StatefulWidget {
  final int triggerSerial;
  final Widget child;

  const ConfettiBurstOverlay({
    super.key,
    required this.triggerSerial,
    required this.child,
  });

  @override
  State<ConfettiBurstOverlay> createState() => _ConfettiBurstOverlayState();
}

class _ConfettiBurstOverlayState extends State<ConfettiBurstOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  final List<_Particle> _particles = [];
  int _handledSerial = 0;

  static const _colors = [
    Color(0xFF38BDF8),
    Color(0xFF34D399),
    Color(0xFFFBBF24),
    Color(0xFFF472B6),
    Color(0xFFA78BFA),
    Color(0xFFFB923C),
  ];

  @override
  void initState() {
    super.initState();
    _handledSerial = widget.triggerSerial;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
  }

  @override
  void didUpdateWidget(covariant ConfettiBurstOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.triggerSerial != _handledSerial && widget.triggerSerial > 0) {
      _handledSerial = widget.triggerSerial;
      _spawnParticles();
      _controller.forward(from: 0);
    }
  }

  void _spawnParticles() {
    final rng = math.Random(widget.triggerSerial * 997);
    _particles.clear();
    for (int i = 0; i < 48; i++) {
      _particles.add(
        _Particle(
          startX: 0.15 + rng.nextDouble() * 0.7,
          startY: 0.05 + rng.nextDouble() * 0.15,
          vx: (rng.nextDouble() - 0.5) * 0.45,
          vy: 0.35 + rng.nextDouble() * 0.55,
          size: 6 + rng.nextDouble() * 6,
          spin: (rng.nextDouble() - 0.5) * 10,
          color: _colors[i % _colors.length],
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            if (!_controller.isAnimating) {
              return const SizedBox.shrink();
            }
            return IgnorePointer(
              child: CustomPaint(
                size: Size.infinite,
                painter: _ConfettiPainter(
                  progress: _controller.value,
                  particles: _particles,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _Particle {
  final double startX;
  final double startY;
  final double vx;
  final double vy;
  final double size;
  final double spin;
  final Color color;

  const _Particle({
    required this.startX,
    required this.startY,
    required this.vx,
    required this.vy,
    required this.size,
    required this.spin,
    required this.color,
  });
}

class _ConfettiPainter extends CustomPainter {
  final double progress;
  final List<_Particle> particles;

  _ConfettiPainter({
    required this.progress,
    required this.particles,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final alpha = (1.0 - progress).clamp(0.0, 1.0);
    for (final p in particles) {
      final x = (p.startX + p.vx * progress) * size.width;
      final y = (p.startY + p.vy * progress + 0.35 * progress * progress) * size.height;
      final paint = Paint()..color = p.color.withValues(alpha: alpha);

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(p.spin * progress);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: p.size, height: p.size * 0.6),
          const Radius.circular(2),
        ),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
