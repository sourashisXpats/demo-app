import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../../extensions/padding_extension.dart';
import '../../../../config/colors.dart';

// --- total amount card ---
class TotalAmountCard extends StatelessWidget {
  const TotalAmountCard({
    super.key,
    required this.total,
    required this.totalPaid,
    required this.totalActiveProjects,
  });

  final double total;
  final double totalPaid;
  final int totalActiveProjects;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryLight,
            AppColors.primary,
            AppColors.primaryDark,
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.white.withAlpha(50),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withAlpha(120),
            blurRadius: 28,
            offset: const Offset(0, 14),
            spreadRadius: 2,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // --- Bubble 1: top-right — scales in from corner ---
            Positioned(
              top: -40,
              right: -30,
              child: Animate(
                effects: const [
                  FadeEffect(
                    duration: Duration(milliseconds: 600),
                    delay: Duration(milliseconds: 100),
                    curve: Curves.easeOut,
                  ),
                  ScaleEffect(
                    begin: Offset(0.3, 0.3),
                    end: Offset(1.0, 1.0),
                    duration: Duration(milliseconds: 700),
                    delay: Duration(milliseconds: 100),
                    curve: Curves.easeOutCubic,
                    alignment: Alignment.topRight,
                  ),
                ],
                child: Container(
                  height: 160,
                  width: 160,
                  decoration: BoxDecoration(
                    color: AppColors.white.withAlpha(30),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
            // --- Bubble 2: bottom-left — scales in from corner ---
            Positioned(
              bottom: -50,
              left: -20,
              child: Animate(
                effects: const [
                  FadeEffect(
                    duration: Duration(milliseconds: 600),
                    delay: Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                  ),
                  ScaleEffect(
                    begin: Offset(0.3, 0.3),
                    end: Offset(1.0, 1.0),
                    duration: Duration(milliseconds: 700),
                    delay: Duration(milliseconds: 200),
                    curve: Curves.easeOutCubic,
                    alignment: Alignment.bottomLeft,
                  ),
                ],
                child: Container(
                  height: 130,
                  width: 130,
                  decoration: BoxDecoration(
                    color: AppColors.white.withAlpha(20),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
            // --- Main content ---
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _totalAmountSection(total: total),
                const SizedBox(height: 16),
                _progressSection(total: total, totalPaid: totalPaid),
                const SizedBox(height: 16),
                // --- divider: fades in after progress ---
                Animate(
                  effects: const [
                    FadeEffect(
                      duration: Duration(milliseconds: 400),
                      delay: Duration(milliseconds: 500),
                    ),
                    SlideEffect(
                      begin: Offset(-0.1, 0),
                      end: Offset.zero,
                      duration: Duration(milliseconds: 400),
                      delay: Duration(milliseconds: 500),
                      curve: Curves.easeOut,
                    ),
                  ],
                  child: Container(
                    height: 1,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.white.withAlpha(0),
                          AppColors.white.withAlpha(80),
                          AppColors.white.withAlpha(0),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // --- bottom section: slides up last ---
                Animate(
                  effects: const [
                    FadeEffect(
                      duration: Duration(milliseconds: 500),
                      delay: Duration(milliseconds: 580),
                      curve: Curves.easeOut,
                    ),
                    SlideEffect(
                      begin: Offset(0, 0.25),
                      end: Offset.zero,
                      duration: Duration(milliseconds: 500),
                      delay: Duration(milliseconds: 580),
                      curve: Curves.easeOutCubic,
                    ),
                  ],
                  child: _totalAmountPaidSection(
                    totalPaid: totalPaid,
                    totalActiveProjects: totalActiveProjects,
                  ),
                ),
              ],
            ).paddingAll(val: 24),
          ],
        ),
      ),
    );
  }
}

// Keep the function wrapper for backward compat with the screen
Widget totalAmountCard({
  required double total,
  required double totalPaid,
  required int totalActiveProjects,
}) =>
    TotalAmountCard(
      total: total,
      totalPaid: totalPaid,
      totalActiveProjects: totalActiveProjects,
    );

// --- progress section ---
Widget _progressSection({required double total, required double totalPaid}) {
  final progress = total > 0 ? (totalPaid / total).clamp(0.0, 1.0) : 0.0;
  final percent = (progress * 100).toStringAsFixed(0);
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Header row: fades + slides up
      Animate(
        effects: const [
          FadeEffect(
            duration: Duration(milliseconds: 400),
            delay: Duration(milliseconds: 280),
            curve: Curves.easeOut,
          ),
          SlideEffect(
            begin: Offset(0, 0.5),
            end: Offset.zero,
            duration: Duration(milliseconds: 400),
            delay: Duration(milliseconds: 280),
            curve: Curves.easeOutCubic,
          ),
        ],
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Collection Progress",
              style: TextStyle(
                color: AppColors.white.withAlpha(180),
                fontSize: 12,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.3,
              ),
            ),
            Text(
              "$percent% collected",
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 8),
      // Progress bar: fades + slides up slightly after label
      Animate(
        effects: const [
          FadeEffect(
            duration: Duration(milliseconds: 500),
            delay: Duration(milliseconds: 360),
            curve: Curves.easeOut,
          ),
          SlideEffect(
            begin: Offset(0, 0.6),
            end: Offset.zero,
            duration: Duration(milliseconds: 400),
            delay: Duration(milliseconds: 360),
            curve: Curves.easeOutCubic,
          ),
        ],
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Stack(
            children: [
              // Background track
              Container(
                height: 6,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.white.withAlpha(40),
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              // Progress fill — animates width on first frame
              LayoutBuilder(
                builder: (context, constraints) => AnimatedContainer(
                  duration: const Duration(milliseconds: 900),
                  curve: Curves.easeOutCubic,
                  height: 6,
                  width: constraints.maxWidth * progress,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.white.withAlpha(230),
                        AppColors.statusInfo,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(6),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.white.withAlpha(80),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

// --- total amount section ---
Widget _totalAmountSection({required double total}) => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Label row: slides down
            Animate(
              effects: const [
                FadeEffect(
                  duration: Duration(milliseconds: 450),
                  delay: Duration(milliseconds: 80),
                  curve: Curves.easeOut,
                ),
                SlideEffect(
                  begin: Offset(0, -0.6),
                  end: Offset.zero,
                  duration: Duration(milliseconds: 450),
                  delay: Duration(milliseconds: 80),
                  curve: Curves.easeOutCubic,
                ),
              ],
              child: Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: AppColors.statusInfo,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.statusInfo.withAlpha(150),
                          blurRadius: 6,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Total Outstanding",
                    style: TextStyle(
                      color: AppColors.white.withAlpha(200),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Amount: slides up + scale pop
            Animate(
              effects: const [
                FadeEffect(
                  duration: Duration(milliseconds: 550),
                  delay: Duration(milliseconds: 160),
                  curve: Curves.easeOut,
                ),
                SlideEffect(
                  begin: Offset(0, 0.4),
                  end: Offset.zero,
                  duration: Duration(milliseconds: 550),
                  delay: Duration(milliseconds: 160),
                  curve: Curves.easeOutCubic,
                ),
                ScaleEffect(
                  begin: Offset(0.75, 0.75),
                  end: Offset(1.0, 1.0),
                  duration: Duration(milliseconds: 550),
                  delay: Duration(milliseconds: 160),
                  curve: Curves.easeOutBack,
                  alignment: Alignment.centerLeft,
                ),
              ],
              child: Text(
                "\$${total.toStringAsFixed(2)}",
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -1.0,
                  height: 1.1,
                ),
              ),
            ),
          ],
        ),
        // Wallet icon: fades + scales in from the right
        Animate(
          effects: const [
            FadeEffect(
              duration: Duration(milliseconds: 450),
              delay: Duration(milliseconds: 220),
              curve: Curves.easeOut,
            ),
            ScaleEffect(
              begin: Offset(0.5, 0.5),
              end: Offset(1.0, 1.0),
              duration: Duration(milliseconds: 500),
              delay: Duration(milliseconds: 220),
              curve: Curves.easeOutBack,
              alignment: Alignment.topRight,
            ),
          ],
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.white.withAlpha(30),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.white.withAlpha(40),
                width: 1,
              ),
            ),
            child: const Icon(
              Icons.account_balance_wallet_rounded,
              color: AppColors.white,
              size: 26,
            ),
          ),
        ),
      ],
    );

Widget _totalAmountPaidSection({
  required double totalPaid,
  required int totalActiveProjects,
}) =>
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // amount
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "TOTAL PAID",
              style: TextStyle(
                color: AppColors.white.withAlpha(180),
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(height: 5),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "\$${totalPaid.toStringAsFixed(2)}",
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(width: 6),
                _glowyPaidBatchIcon(),
              ],
            ),
          ],
        ),

        // divider
        Container(
          width: 1,
          height: 40,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.white.withAlpha(0),
                AppColors.white.withAlpha(80),
                AppColors.white.withAlpha(0),
              ],
            ),
          ),
        ),

        // projects
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              "ACTIVE PROJECTS",
              style: TextStyle(
                color: AppColors.white.withAlpha(180),
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(height: 5),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.white.withAlpha(50),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(
                    Icons.folder_rounded,
                    size: 14,
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  "$totalActiveProjects",
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            )
          ],
        ),
      ],
    );

Widget _glowyPaidBatchIcon() => const _GlowyPaidBadge();

class _GlowyPaidBadge extends StatefulWidget {
  const _GlowyPaidBadge();

  @override
  State<_GlowyPaidBadge> createState() => _GlowyPaidBadgeState();
}

class _GlowyPaidBadgeState extends State<_GlowyPaidBadge>
    with TickerProviderStateMixin {
  late final AnimationController _borderCtrl;
  late final AnimationController _bounceCtrl;
  late final Animation<double> _bounceAnim;

  @override
  void initState() {
    super.initState();

    // Continuous border spin — 2s per full rotation
    _borderCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();

    // Heartbeat bounce: sharp pop up → springy settle back, repeats every ~2.5s
    _bounceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _bounceAnim = TweenSequence<double>([
      // Phase 1: quick scale-up (0→150ms)
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: 1.16)
            .chain(CurveTween(curve: Curves.easeOutCubic)),
        weight: 25,
      ),
      // Phase 2: overshoot slightly then settle (150→600ms)
      TweenSequenceItem(
        tween: Tween(begin: 1.16, end: 1.0)
            .chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 75,
      ),
    ]).animate(_bounceCtrl);

    // _startBounceLoop();
  }

  /* TODO: bounce animation
  Future<void> _startBounceLoop() async {
    while (mounted) {
      await Future.delayed(const Duration(milliseconds: 2200));
      if (!mounted) break;
      _bounceCtrl.forward(from: 0);
    }
  }*/

  @override
  void dispose() {
    _borderCtrl.dispose();
    _bounceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Extra padding so the painter can draw outside the badge fill
    const double borderPad = 3.0;

    return AnimatedBuilder(
      animation: Listenable.merge([_borderCtrl, _bounceAnim]),
      builder: (context, child) => Transform.scale(
        scale: _bounceAnim.value,
        child: CustomPaint(
          painter: _RotatingBorderPainter(
            progress: _borderCtrl.value,
            borderRadius: 9,   // slightly larger than the inner 7 to wrap it
            strokeWidth: 1.5,
            inset: borderPad,  // matches the padding below
          ),
          child: child,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(borderPad),
        child: Animate(
          onPlay: (controller) => controller.repeat(),
          effects: [
            ShimmerEffect(
              duration: const Duration(milliseconds: 750),
              delay: const Duration(milliseconds: 2000),
              color: AppColors.white.withAlpha(120),
              angle: 0.5,
            ),
          ],
          child: Container(
            height: 20,
            width: 40,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.statusSuccess,
                  AppColors.statusSuccessLight,
                ],
              ),
              borderRadius: BorderRadius.circular(7),
            ),
            child: const Center(
              child: Text(
                'PAID',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Paints a rotating sweep-gradient stroke *outside* the inner widget.
/// The [inset] value should match the padding wrapping the child so the
/// stroke sits right on the edge of the green fill.
class _RotatingBorderPainter extends CustomPainter {
  const _RotatingBorderPainter({
    required this.progress,
    required this.borderRadius,
    required this.strokeWidth,
    required this.inset,
  });

  final double progress;
  final double borderRadius;
  final double strokeWidth;
  final double inset;

  @override
  void paint(Canvas canvas, Size size) {
    // The rrect sits just inside the padding area, centered on the border edge
    final rect = Rect.fromLTWH(
      inset - strokeWidth / 2,
      inset - strokeWidth / 2,
      size.width - 2 * inset + strokeWidth,
      size.height - 2 * inset + strokeWidth,
    );
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));

    final sweepGradient = SweepGradient(
      center: Alignment.center,
      startAngle: 0,
      endAngle: 6.2832,
      transform: GradientRotation(progress * 6.2832),
      colors: const [
        AppColors.statusSuccessLight,         // bright
        AppColors.statusSuccess,              // mid
        Color(0xFF006644),                    // dark (near-transparent segment)
        AppColors.statusSuccess,              // mid
        AppColors.statusSuccessLight,         // bright
      ],
      stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
    );

    final shaderRect = Offset.zero & size;

    // Glow pass
    canvas.drawRRect(
      rrect,
      Paint()
        ..shader = sweepGradient.createShader(shaderRect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth + 2
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );

    // Crisp border pass on top
    canvas.drawRRect(
      rrect,
      Paint()
        ..shader = sweepGradient.createShader(shaderRect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );
  }

  @override
  bool shouldRepaint(_RotatingBorderPainter old) => old.progress != progress;
}
