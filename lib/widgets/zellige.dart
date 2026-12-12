import 'dart:math' as math;
import 'package:flutter/material.dart';

const Color kGold = Color(0xFFD4AF37);
const Color kRed = Color(0xFFC1272D);
const Color kGreen = Color(0xFF006233);

/// Motif zellige : étoiles à 8 branches répétées
class ZelligePainter extends CustomPainter {
  final Color color;
  final double cell;
  const ZelligePainter({required this.color, this.cell = 72});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;

    for (double y = 0; y <= size.height + cell; y += cell) {
      for (double x = 0; x <= size.width + cell; x += cell) {
        drawStar(canvas, Offset(x, y), cell * 0.45, paint);
        drawStar(canvas, Offset(x + cell / 2, y + cell / 2), cell * 0.22, paint);
        canvas.drawCircle(Offset(x + cell / 2, y + cell / 2), cell * 0.36, paint);
      }
    }
  }

  /// Étoile à 8 branches = deux carrés superposés (un tourné de 45°)
  static void drawStar(Canvas canvas, Offset c, double r, Paint paint) {
    for (final rot in [0.0, math.pi / 4]) {
      final path = Path();
      for (int i = 0; i < 4; i++) {
        final a = rot + math.pi / 4 + i * math.pi / 2;
        final p = Offset(c.dx + r * math.cos(a), c.dy + r * math.sin(a));
        if (i == 0) {
          path.moveTo(p.dx, p.dy);
        } else {
          path.lineTo(p.dx, p.dy);
        }
      }
      path.close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Logo : cercle doré + étoile qui tourne + boussole
class AppLogo extends StatefulWidget {
  final double size;
  const AppLogo({super.key, this.size = 120});

  @override
  State<AppLogo> createState() => _AppLogoState();
}

class _AppLogoState extends State<AppLogo> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    return SizedBox(
      width: s,
      height: s,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF5A1015),
              border: Border.all(color: kGold, width: 3),
              boxShadow: const [
                BoxShadow(color: Colors.black38, blurRadius: 16, offset: Offset(0, 6)),
              ],
            ),
          ),
          RotationTransition(
            turns: _c,
            child: CustomPaint(
              size: Size.square(s * 0.86),
              painter: _LogoStarPainter(),
            ),
          ),
          RotationTransition(
            turns: ReverseAnimation(_c),
            child: CustomPaint(
              size: Size.square(s * 0.40),
              painter: _PentagramPainter(),
            ),
          ),        ],
      ),
    );
  }
}

class _LogoStarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;
    final line = Paint()
      ..color = kGold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    ZelligePainter.drawStar(canvas, c, r * 0.95, line);
    ZelligePainter.drawStar(canvas, c, r * 0.62, line);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
/// Pentagramme (Khatem Sliman), comme sur le drapeau marocain
class _PentagramPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;

    final path = Path()..fillType = PathFillType.evenOdd;
    for (int i = 0; i < 5; i++) {
      final a = -math.pi / 2 + i * 4 * math.pi / 5; // saut de 144°
      final p = Offset(c.dx + r * math.cos(a), c.dy + r * math.sin(a));
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    path.close();

    // Remplissage vert
    canvas.drawPath(
      path,
      Paint()
        ..color = kGreen
        ..style = PaintingStyle.fill,
    );
    // Contour doré
    canvas.drawPath(
      path,
      Paint()
        ..color = kGold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}