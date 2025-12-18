import 'package:flutter/material.dart';
import 'dart:math' as math;

/// Enum for card style variants - matching screenshot exactly
enum ClassCardStyle { tan, blue }

/// Model for classroom data
class ClassroomData {
  final String title;
  final String code;
  final String students;
  final ClassCardStyle style;

  const ClassroomData({
    required this.title,
    required this.code,
    required this.students,
    this.style = ClassCardStyle.blue,
  });
}

/// Custom painter for decorative background elements like in screenshot
class DecorationsPainter extends CustomPainter {
  final ClassCardStyle style;

  DecorationsPainter({required this.style});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withAlpha(35)
      ..style = PaintingStyle.fill;

    // Draw star at top right
    _drawStar(canvas, Offset(size.width - 45, 18), 10, paint);

    // Draw graduation cap at bottom right
    _drawGraduationCap(
      canvas,
      Offset(size.width - 55, size.height - 20),
      paint,
    );

    // Draw triangle ruler
    _drawTriangleRuler(
      canvas,
      Offset(size.width - 25, size.height - 45),
      paint,
    );

    // Draw laptop
    _drawLaptop(canvas, Offset(size.width - 95, size.height - 15), paint);

    // Draw pencil
    _drawPencil(canvas, Offset(size.width - 20, 35), paint);
  }

  void _drawStar(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    final double angle = math.pi / 5;
    for (int i = 0; i < 10; i++) {
      final r = i.isEven ? radius : radius / 2;
      final x = center.dx + r * math.cos(i * angle - math.pi / 2);
      final y = center.dy + r * math.sin(i * angle - math.pi / 2);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawGraduationCap(Canvas canvas, Offset pos, Paint paint) {
    final path = Path();
    path.moveTo(pos.dx, pos.dy - 12);
    path.lineTo(pos.dx + 18, pos.dy);
    path.lineTo(pos.dx, pos.dy + 6);
    path.lineTo(pos.dx - 18, pos.dy);
    path.close();
    canvas.drawPath(path, paint);
    final rect = Rect.fromCenter(
      center: Offset(pos.dx, pos.dy - 4),
      width: 12,
      height: 6,
    );
    canvas.drawRect(rect, paint);
  }

  void _drawTriangleRuler(Canvas canvas, Offset pos, Paint paint) {
    final path = Path();
    path.moveTo(pos.dx, pos.dy);
    path.lineTo(pos.dx + 22, pos.dy);
    path.lineTo(pos.dx, pos.dy - 28);
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawLaptop(Canvas canvas, Offset pos, Paint paint) {
    final screenRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(pos.dx, pos.dy - 16, 26, 16),
      const Radius.circular(2),
    );
    canvas.drawRRect(screenRect, paint);
    final baseRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(pos.dx - 2, pos.dy, 30, 4),
      const Radius.circular(1),
    );
    canvas.drawRRect(baseRect, paint);
  }

  void _drawPencil(Canvas canvas, Offset pos, Paint paint) {
    canvas.save();
    canvas.translate(pos.dx, pos.dy);
    canvas.rotate(-math.pi / 4);
    canvas.drawRect(Rect.fromLTWH(-2.5, 0, 5, 22), paint);
    final tipPath = Path();
    tipPath.moveTo(-2.5, 22);
    tipPath.lineTo(2.5, 22);
    tipPath.lineTo(0, 28);
    tipPath.close();
    canvas.drawPath(tipPath, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// A single classroom card widget matching the screenshot design exactly
class ClassroomCard extends StatelessWidget {
  final ClassroomData data;

  const ClassroomCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    // Exact gradients from screenshot - tan/brown and blue
    final gradient = data.style == ClassCardStyle.tan
        ? const LinearGradient(
            colors: [Color(0xFFD4A574), Color(0xFFC49A6C)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          )
        : const LinearGradient(
            colors: [Color(0xFF6BA3D6), Color(0xFF4A7FB8)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          );

    // Code text color - yellowish for tan cards, light blue for blue cards
    final codeColor = data.style == ClassCardStyle.tan
        ? const Color(0xFFFFE4B5)
        : const Color(0xFFADD8E6);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        elevation: 2,
        shadowColor: Colors.black26,
        child: InkWell(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Bạn vừa chọn lớp: ${data.title}"),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
          child: Container(
            height: 110,
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              children: [
                // Custom painted decorations matching screenshot
                Positioned.fill(
                  child: CustomPaint(
                    painter: DecorationsPainter(style: data.style),
                  ),
                ),
                // Content
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 40, 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Book icon container
                      _buildBookIcon(),
                      const SizedBox(width: 12),
                      // Text content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              data.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                height: 1.2,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              data.code,
                              style: TextStyle(
                                color: codeColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              data.students,
                              style: TextStyle(
                                color: Colors.white.withAlpha(200),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Menu button (three dots)
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () => _showCardMenu(context),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      child: const Icon(
                        Icons.more_horiz,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBookIcon() {
    return Container(
      width: 40,
      height: 52,
      decoration: BoxDecoration(
        color: const Color(
          0xFFD2691E,
        ), // Orange/brown book color like screenshot
        borderRadius: BorderRadius.circular(3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(40),
            blurRadius: 3,
            offset: const Offset(1, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Book spine (left edge)
          Positioned(
            left: 3,
            top: 6,
            bottom: 6,
            child: Container(
              width: 2,
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(150),
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ),
          // Book lines (representing pages/text)
          Positioned(
            left: 10,
            top: 12,
            right: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 2,
                  width: 18,
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(150),
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  height: 2,
                  width: 14,
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(120),
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  height: 2,
                  width: 16,
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(100),
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showCardMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.visibility),
              title: const Text('Xem chi tiết'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Chỉnh sửa'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.share),
              title: const Text('Chia sẻ'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

/// Main classroom page with the new design matching screenshot exactly
class MyClassroomPage extends StatelessWidget {
  const MyClassroomPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Exact data from screenshot
    final classrooms = [
      const ClassroomData(
        title: "XML và ứng dụng - Nhóm 1",
        code: "2025-2026.1.TIN4583.001",
        students: "58 học viên",
        style: ClassCardStyle.tan,
      ),
      const ClassroomData(
        title: "Lập trình ứng dụng cho các thiết bị di động",
        code: "2025-2026.1.TIN4403.006",
        students: "55 học viên",
        style: ClassCardStyle.tan,
      ),
      const ClassroomData(
        title: "Java nâng cao - Nhóm 3",
        code: "2025-2026.1.TIN4403.005",
        students: "52 học viên",
        style: ClassCardStyle.blue,
      ),
      const ClassroomData(
        title: "Japanese N5 - Nhóm 3",
        code: "2025-2026.1.TIN4403.004",
        students: "50 học viên",
        style: ClassCardStyle.blue,
      ),
      const ClassroomData(
        title: "Lập trình hướng đối tượng - Nhóm 3",
        code: "2025-2026.1.TIN4403.003",
        students: "52 học viên",
        style: ClassCardStyle.blue,
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        title: const Text(
          "Lớp học của tôi",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.5,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: classrooms.length,
        itemBuilder: (context, index) {
          return ClassroomCard(data: classrooms[index]);
        },
      ),
    );
  }
}

// Keep legacy widget for backwards compatibility
class MyClassroom extends StatelessWidget {
  final String title;
  final String code;
  final String students;
  final String imageUrl;

  const MyClassroom({
    super.key,
    required this.title,
    required this.code,
    required this.students,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return ClassroomCard(
      data: ClassroomData(
        title: title,
        code: code,
        students: students,
        style: ClassCardStyle.blue,
      ),
    );
  }
}
