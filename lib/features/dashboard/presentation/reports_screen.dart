import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../constants/text_font_style.dart';
import '../../finance_core/theme/finance_theme.dart';
import '../../finance_core/widgets/glass_card.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  bool isWeekly = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FinanceColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: Colors.white),
        title: Text('Graphical Report',
            style: TextFontStyle.textStylec18cFFFFFFInter600),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Interval selector
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _intervalBtn('Weekly', isWeekly,
                      () => setState(() => isWeekly = true)),
                  SizedBox(width: 16.w),
                  _intervalBtn('Monthly', !isWeekly,
                      () => setState(() => isWeekly = false)),
                ],
              ),
              SizedBox(height: 32.h),

              // Placeholder for Line Graph
              Text('Trend Analysis',
                  style: TextFontStyle.textStylec16cFFFFFFInter600),
              SizedBox(height: 16.h),
              GlassCard(
                padding: EdgeInsets.all(20.w),
                child: SizedBox(
                  height: 200.h,
                  child: CustomPaint(
                    painter: _LineGraphPlaceholderPainter(),
                  ),
                ),
              ),
              SizedBox(height: 32.h),

              // Placeholder for 3D Pie Graph
              Text('Expense Breakdown',
                  style: TextFontStyle.textStylec16cFFFFFFInter600),
              SizedBox(height: 16.h),
              GlassCard(
                padding: EdgeInsets.all(20.w),
                child: SizedBox(
                  height: 240.h,
                  child: CustomPaint(
                    painter: _PieGraphPlaceholderPainter(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _intervalBtn(String text, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: active ? FinanceColors.primary : FinanceColors.cardSurface,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Text(
          text,
          style: TextFontStyle.textStylec14cFFFFFFInter400.copyWith(
            fontWeight: active ? FontWeight.bold : FontWeight.normal,
            color: active ? Colors.white : Colors.white54,
          ),
        ),
      ),
    );
  }
}

class _LineGraphPlaceholderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = FinanceColors.income
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(0, size.height);
    path.quadraticBezierTo(size.width * 0.25, size.height * 0.5,
        size.width * 0.5, size.height * 0.8);
    path.quadraticBezierTo(
        size.width * 0.75, size.height * 0.2, size.width, size.height * 0.4);

    canvas.drawPath(path, paint);

    // Points
    canvas.drawCircle(Offset(size.width * 0.5, size.height * 0.8), 5,
        paint..style = PaintingStyle.fill);
    canvas.drawCircle(Offset(size.width, size.height * 0.4), 5, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PieGraphPlaceholderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.height * 0.4;

    final paint1 = Paint()
      ..color = FinanceColors.expense
      ..style = PaintingStyle.fill;
    final paint2 = Paint()
      ..color = FinanceColors.primary
      ..style = PaintingStyle.fill;
    final paint3 = Paint()
      ..color = Colors.orangeAccent
      ..style = PaintingStyle.fill;

    final rect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawArc(rect, 0, 2.5, true, paint1);
    canvas.drawArc(rect, 2.5, 2.0, true, paint2);
    canvas.drawArc(rect, 4.5, 1.78, true, paint3);

    // Simulate 3D base
    final rect3d = Rect.fromCenter(
        center: center.translate(0, 10), width: radius * 2, height: radius * 2);
    canvas.drawArc(rect3d, 0, 3.14, true, Paint()..color = Colors.white12);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
