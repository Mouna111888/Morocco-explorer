import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'zellige.dart';

/// Étoiles statiques (utilisées dans le header de l'accueil)
class StarsPainter extends CustomPainter {
  final int count;
  const StarsPainter({this.count = 40});

  @override
  void paint(Canvas canvas, Size size) {
    final rnd = math.Random(7);
    for (int i = 0; i < count; i++) {
      final x = rnd.nextDouble() * size.width;
      final y = rnd.nextDouble() * size.height;
      final r = 0.6 + rnd.nextDouble() * 1.4;
      final alpha = 0.4 + rnd.nextDouble() * 0.6;
      canvas.drawCircle(
        Offset(x, y),
        r,
        Paint()..color = Color.fromRGBO(255, 233, 168, alpha),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Scène animée : nuit étoilée, lune qui descend, minaret et dunes qui montent
class DesertPainter extends CustomPainter {
  final Animation<double> intro; // 0 → 1, une seule fois
  final Animation<double> twinkle; // 0 → 1, en boucle

  DesertPainter({required this.intro, required this.twinkle})
      : super(repaint: Listenable.merge([intro, twinkle]));

  /// Progression d'une phase de l'animation (entre start et end)
  static double _seg(double t, double start, double end, Curve curve) {
    final x = ((t - start) / (end - start)).clamp(0.0, 1.0).toDouble();
    return curve.transform(x);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height;
    final t = intro.value;

    final duneT = _seg(t, 0.00, 0.55, Curves.easeOutCubic);
    final minT = _seg(t, 0.05, 0.70, Curves.easeOutCubic);
    final moonT = _seg(t, 0.10, 0.80, Curves.easeOutBack); // petit rebond
    final starT = _seg(t, 0.20, 1.00, Curves.linear);

    _stars(canvas, size, starT);
    _moon(canvas, size, moonT);

    // Minaret : monte derrière les dunes
    canvas.save();
    canvas.translate(0, (1 - minT) * h * 0.45);
    _minaret(canvas, size.width * 0.80, h * 0.86,
        math.min(size.width, h) / 420 + 0.4);
    canvas.restore();

    // Dunes + palmiers + chameau : montent du bas
    final sway = math.sin(2 * math.pi * twinkle.value);
    final u = math.min(size.width, h) / 600;

    canvas.save();
    canvas.translate(0, (1 - duneT) * h * 0.25);
    _dune(canvas, size, h * 0.82, h * 0.035, 1, const Color(0xFF5A1217),
        crest: true);
    _dune(canvas, size, h * 0.88, h * 0.04, -1, const Color(0xFF3F0C10));

    // Palmiers (ils se balancent doucement)
    _palm(canvas, Offset(size.width * 0.06, h * 0.90), h * 0.20, sway);
    _palm(canvas, Offset(size.width * 0.12, h * 0.90), h * 0.14, -sway);
    _palm(canvas, Offset(size.width * 0.94, h * 0.89), h * 0.17, sway);

    // Chameau
    _camel(canvas, Offset(size.width * 0.30, h * 0.915), u);

    _dune(canvas, size, h * 0.94, h * 0.03, 1, const Color(0xFF2A070A));
    canvas.restore();
  }

  void _stars(Canvas canvas, Size size, double starT) {
    final rnd = math.Random(7);
    for (int i = 0; i < 70; i++) {
      final x = rnd.nextDouble() * size.width;
      final y = rnd.nextDouble() * size.height * 0.85;
      final r = 0.6 + rnd.nextDouble() * 1.4;
      final phase = rnd.nextDouble();
      final delay = rnd.nextDouble() * 0.6;

      final lt = ((starT - delay) / (1 - delay)).clamp(0.0, 1.0).toDouble();
      if (lt <= 0) continue;

      // scintillement continu
      final tw = 0.65 + 0.35 * math.sin(2 * math.pi * (twinkle.value + phase));
      // l'étoile "tombe" du ciel en apparaissant
      final fall = (1 - Curves.easeOut.transform(lt)) * size.height * 0.12;

      canvas.drawCircle(
        Offset(x, y - fall),
        r,
        Paint()
          ..color = Color.fromRGBO(
              255, 233, 168, (lt * tw).clamp(0.0, 1.0).toDouble()),
      );
    }
  }

  void _moon(Canvas canvas, Size size, double moonT) {
    final w = size.width;
    final h = size.height;
    final moonR = math.min(w, h) * 0.07;
    final targetY = h * 0.17;
    final startY = -moonR * 3;
    final y = startY + (targetY - startY) * moonT; // descend (avec rebond)
    final c = Offset(w * 0.25, y);

    final glow = (0.2 * moonT.clamp(0.0, 1.0)).toDouble();
    canvas.drawCircle(
      c,
      moonR * 1.8,
      Paint()
        ..color = Color.fromRGBO(212, 175, 55, glow)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24),
    );

    final moon = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: c, radius: moonR)),
      Path()
        ..addOval(Rect.fromCircle(
          center: c.translate(moonR * 0.45, -moonR * 0.15),
          radius: moonR * 0.85,
        )),
    );
    canvas.drawPath(moon, Paint()..color = kGold);
  }

  void _palm(Canvas canvas, Offset base, double ht, double sway) {
    final p = Paint()..color = const Color(0xFF1A0406);
    final top = Offset(base.dx + ht * 0.10 + sway * ht * 0.03, base.dy - ht);

    // Tronc courbé
    final trunk = Path()
      ..moveTo(base.dx - ht * 0.03, base.dy)
      ..quadraticBezierTo(
          base.dx + ht * 0.02, base.dy - ht * 0.5, top.dx - ht * 0.012, top.dy)
      ..lineTo(top.dx + ht * 0.012, top.dy)
      ..quadraticBezierTo(
          base.dx + ht * 0.07, base.dy - ht * 0.5, base.dx + ht * 0.03, base.dy)
      ..close();
    canvas.drawPath(trunk, p);

    // Feuilles en éventail
    final len = ht * 0.42;
    for (int i = 0; i < 7; i++) {
      final a = (190 + i * 26.7) * math.pi / 180 + sway * 0.08;
      final dir = Offset(math.cos(a), math.sin(a));
      final tip = top + dir * len + Offset(0, len * 0.30);
      final ctrl = top + dir * len * 0.55 + Offset(0, -len * 0.20);
      final leaf = Path()
        ..moveTo(top.dx, top.dy)
        ..quadraticBezierTo(ctrl.dx, ctrl.dy, tip.dx, tip.dy)
        ..quadraticBezierTo(ctrl.dx, ctrl.dy + len * 0.14, top.dx, top.dy)
        ..close();
      canvas.drawPath(leaf, p);
    }
  }

  void _camel(Canvas canvas, Offset base, double u) {
    final p = Paint()..color = const Color(0xFF1A0406);
    final stroke = Paint()
      ..color = const Color(0xFF1A0406)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.save();
    canvas.translate(base.dx, base.dy); // pieds du chameau = (0, 0)

    // Corps + bosse
    canvas.drawOval(
        Rect.fromCenter(
            center: Offset(0, -52 * u), width: 68 * u, height: 30 * u),
        p);
    canvas.drawOval(
        Rect.fromCenter(
            center: Offset(-4 * u, -68 * u), width: 24 * u, height: 22 * u),
        p);

    // 4 pattes
    stroke.strokeWidth = 5 * u;
    canvas.drawLine(Offset(-24 * u, -46 * u), Offset(-27 * u, 0), stroke);
    canvas.drawLine(Offset(-14 * u, -46 * u), Offset(-12 * u, 0), stroke);
    canvas.drawLine(Offset(14 * u, -46 * u), Offset(11 * u, 0), stroke);
    canvas.drawLine(Offset(24 * u, -46 * u), Offset(28 * u, 0), stroke);

    // Cou
    stroke.strokeWidth = 9 * u;
    final neck = Path()
      ..moveTo(26 * u, -56 * u)
      ..quadraticBezierTo(46 * u, -66 * u, 44 * u, -90 * u);
    canvas.drawPath(neck, stroke);

    // Tête
    canvas.save();
    canvas.translate(50 * u, -94 * u);
    canvas.rotate(0.35);
    canvas.drawOval(
        Rect.fromCenter(center: Offset.zero, width: 22 * u, height: 10 * u),
        p);
    canvas.restore();

    // Queue
    stroke.strokeWidth = 2.5 * u;
    canvas.drawLine(
        Offset(-33 * u, -56 * u), Offset(-39 * u, -38 * u), stroke);

    canvas.restore();
  }

  void _dune(Canvas canvas, Size size, double baseY, double amp, double flip,
      Color color,
      {bool crest = false}) {
    final w = size.width;
    final a = amp * flip;

    final top = Path()
      ..moveTo(0, baseY)
      ..cubicTo(w * 0.25, baseY - a * 2, w * 0.45, baseY + a * 2, w * 0.65,
          baseY - a * 0.5)
      ..cubicTo(w * 0.8, baseY - a * 2.2, w * 0.9, baseY + a * 0.4, w,
          baseY - a);

    final fill = Path.from(top)
      ..lineTo(w, size.height * 1.3)
      ..lineTo(0, size.height * 1.3)
      ..close();
    canvas.drawPath(fill, Paint()..color = color);

    if (crest) {
      canvas.drawPath(
        top,
        Paint()
          ..color = const Color(0x88D4AF37)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
    }
  }

  void _minaret(Canvas canvas, double cx, double baseY, double s) {
    final p = Paint()..color = const Color(0xFF2A070A);
    final gold = Paint()..color = const Color(0x66D4AF37);

    final w = 36 * s;
    final h = 150 * s;
    canvas.drawRect(Rect.fromLTWH(cx - w / 2, baseY - h, w, h), p);

    final w2 = w * 0.55;
    final h2 = 26 * s;
    canvas.drawRect(Rect.fromLTWH(cx - w2 / 2, baseY - h - h2, w2, h2), p);

    canvas.drawArc(
      Rect.fromCenter(
          center: Offset(cx, baseY - h - h2), width: w2, height: w2),
      math.pi,
      math.pi,
      true,
      p,
    );

    final topY = baseY - h - h2 - w2 / 2;
    canvas.drawCircle(Offset(cx, topY - 3 * s), 3.5 * s, p);
    canvas.drawRect(
        Rect.fromLTWH(cx - 1 * s, topY - 13 * s, 2 * s, 10 * s), p);

    canvas.drawRect(
        Rect.fromLTWH(cx - w / 2, baseY - h * 0.62, w, 5 * s), gold);
    canvas.drawRect(
        Rect.fromLTWH(cx - w / 2, baseY - h * 0.88, w, 3 * s), gold);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}