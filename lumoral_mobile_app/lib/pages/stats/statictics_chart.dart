import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schedule/customer_stats.graphql.dart';
import 'package:lumoral_mobile_app/utils/hex_color.dart';

class LineChart extends StatelessWidget {
  final List<Query$Stats$customer$stats$feedback> scores;

  const LineChart(this.scores, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Stack(
        children: [
          CustomPaint(
            size: Size(MediaQuery.of(context).size.width - 109, 153),
            painter: _GridPainter(),
          ),
          for (Query$Stats$customer$stats$feedback result in scores)
            CustomPaint(
              size: Size(MediaQuery.of(context).size.width - 109, 153),
              painter: _LinePainter(result),
            ),
        ],
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  final Paint linePaint = Paint()
    ..style = PaintingStyle.stroke
    ..color = Colors.grey.shade400;
  final _maxLines = 11;

  @override
  void paint(Canvas canvas, Size size) {
    final drawableHeight = size.height;
    final drawableWidth = size.width;

    final heightPerUnit = drawableHeight / _maxLines;

    final points = List<int>.generate(_maxLines - 1, (i) => i + 1).map((yp) {
      final dy = drawableHeight - yp * heightPerUnit;
      final lineStartPoint = Offset(0, dy);
      final lineEndPoint = Offset(drawableWidth, dy);
      return [lineStartPoint, lineEndPoint];
    }).reduce((value, element) {
      value.addAll(element);
      return value;
    }).toList();

    final path = _computePath(points);
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }

  Path _computePath(List<Offset> points) {
    final path = Path();
    for (var i = 0; i < points.length; i++) {
      final p = points[i];
      if (i % 2 == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    return path;
  }
}

class _LinePainter extends CustomPainter {
  late List<int> scores;
  final int _max = 11;
  late Paint linePaint;
  late Paint dotPaintFill;
  late bool connectsWithLine;
  late double dotRadius;
  _LinePainter(Query$Stats$customer$stats$feedback scores) {
    this.scores = scores.feedback.map((e) {
      if (e.response is int) {
        connectsWithLine = true;
        dotRadius = 3;
        return int.parse(e.response.toString());
      } else if (e.response is bool) {
        connectsWithLine = false;
        dotRadius = 5;
        return e.response == true ? 1 : 0;
      }
      return 0;
    }).toList();

    linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = HexColor.fromHex(scores.color)
      ..strokeWidth = 2;
    dotPaintFill = Paint()..color = HexColor.fromHex(scores.color);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final drawableHeight = size.height;
    final drawableWidth = size.width;
    final widthPerUnit = drawableWidth / scores.length.toDouble();

    final heightPerUnit = drawableHeight / _max;
    final lt = Offset(widthPerUnit / 2.0, 0);
    final points = _computePoints(lt, widthPerUnit, drawableHeight, heightPerUnit);
    if (connectsWithLine) {
      final path = _computePath(points);
      canvas.drawPath(path, linePaint);
    }
    _drawDataPoints(canvas, points, dotPaintFill);
  }

  List<Offset> _computePoints(Offset lt, double widthPerUnit, double drawableHeight, double heightPerUnit) {
    return scores.map((yp) {
      final dy = drawableHeight - yp * heightPerUnit;
      final dp = lt + Offset(0, dy);
      lt += Offset(widthPerUnit, 0);
      return dp;
    }).toList();
  }

  Path _computePath(List<Offset> points) {
    final path = Path();
    for (var i = 0; i < points.length; i++) {
      final p = points[i];
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    return path;
  }

  void _drawDataPoints(Canvas canvas, List<Offset> points, Paint dotPaintFill) {
    for (var dp in points) {
      // points that have y = 0, should not be paint
      canvas.drawCircle(dp, dotRadius, dp.dy > 152 ? (Paint()..color = Colors.transparent) : dotPaintFill);
      if (connectsWithLine) {
        canvas.drawCircle(dp, dotRadius, linePaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
