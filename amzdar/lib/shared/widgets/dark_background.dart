import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

/// The animated dark background used across auth screens
class DarkBackground extends StatelessWidget {
  final Widget child;

  const DarkBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Base gradient
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF020817), Color(0xFF0F172A), Color(0xFF020817)],
            ),
          ),
        ),
        // Blur blobs
        Positioned(
          top: -80,
          left: -80,
          child: _Blob(color: AppColors.primary.withOpacity(0.3), size: 300),
        ),
        Positioned(
          top: 150,
          right: -80,
          child: _Blob(color: AppColors.accent.withOpacity(0.15), size: 280),
        ),
        Positioned(
          bottom: -80,
          left: MediaQuery.of(context).size.width * 0.3,
          child: _Blob(color: AppColors.clientBlue.withOpacity(0.2), size: 280),
        ),
        // Dot grid overlay
        Opacity(
          opacity: 0.04,
          child: CustomPaint(
            size: Size(MediaQuery.of(context).size.width, MediaQuery.of(context).size.height),
            painter: _DotGridPainter(),
          ),
        ),
        // Content
        child,
      ],
    );
  }
}

class _Blob extends StatelessWidget {
  final Color color;
  final double size;
  const _Blob({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
      child: BackdropFilter(
        filter: ColorFilter.mode(color, BlendMode.multiply),
        child: const SizedBox(),
      ),
    );
  }
}

class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;
    const spacing = 40.0;
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
