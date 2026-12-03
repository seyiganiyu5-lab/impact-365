import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/auth_links.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../onboarding/onboarding_screen.dart';

/// Animated splash: the ring appears, the gold star shoots into place,
/// then the name and tagline reveal. Afterwards we go to /home (the router
/// sends signed-out users to /welcome).
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  // Each step of the animation runs in its own slice of the timeline (0..1).
  late final Animation<double> _ringScale;
  late final Animation<double> _ringFade;
  late final Animation<double> _ringTurn;
  late final Animation<double> _starTravel;
  late final Animation<double> _starFade;
  late final Animation<double> _title;
  late final Animation<double> _tagline;
  late final Animation<double> _exit;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3200),
    );

    Animation<double> step(
      double from,
      double to, [
      Curve curve = Curves.easeOut,
    ]) => CurvedAnimation(
      parent: _c,
      curve: Interval(from, to, curve: curve),
    );

    _ringScale = Tween(
      begin: 0.55,
      end: 1.0,
    ).animate(step(0.0, 0.30, Curves.easeOutBack));
    _ringFade = step(0.0, 0.18);
    _ringTurn = Tween(
      begin: -0.35,
      end: 0.0,
    ).animate(step(0.0, 0.32, Curves.easeOutCubic));
    _starTravel = step(0.22, 0.46, Curves.easeOutCubic);
    _starFade = step(0.22, 0.30);
    _title = step(0.46, 0.68, Curves.easeOutCubic);
    _tagline = step(0.60, 0.78);
    _exit = step(0.90, 1.0, Curves.easeIn);

    _c.addStatusListener((status) {
      if (status == AnimationStatus.completed) _goNext();
    });
  }

  /// First launch → onboarding (for everyone). Otherwise /home; the router
  /// sends signed-out users to /welcome.
  Future<void> _goNext() async {
    // Opened from a password-reset email: go straight to the new password.
    if (AuthFlow.recoveryPending) {
      if (mounted) context.go('/reset-password');
      return;
    }
    final seen = await OnboardingScreen.isDone();
    if (mounted) context.go(seen ? '/home' : '/onboarding');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Load the onboarding pictures while the animation plays.
    for (final image in OnboardingScreen.images) {
      precacheImage(AssetImage(image), context);
    }
    if (_c.isAnimating || _c.isCompleted) return;
    // Respect the "reduce motion" accessibility setting.
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.duration = const Duration(milliseconds: 900);
    }
    _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final markHeight = math.min(size.width * 0.5, 220.0);
    // Mark artwork is 705 x 843.
    final markWidth = markHeight * 705 / 843;

    return Scaffold(
      backgroundColor: AppColors.deepPurple,
      body: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => Opacity(
          opacity: 1 - _exit.value,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: markWidth,
                      height: markHeight,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          _buildRing(markWidth, markHeight),
                          _buildStar(markWidth, markHeight),
                        ],
                      ),
                    ),
                    SizedBox(height: markHeight * 0.22),
                    _buildTitle(),
                    const SizedBox(height: 10),
                    _buildTagline(context),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRing(double w, double h) {
    return Positioned.fill(
      child: Opacity(
        opacity: _ringFade.value,
        child: Transform.rotate(
          angle: _ringTurn.value,
          child: Transform.scale(
            scale: _ringScale.value,
            child: Image.asset(
              'assets/images/logo_ring_white.png',
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStar(double w, double h) {
    // The star flies in along its own diagonal, from bottom-left.
    final t = _starTravel.value;
    final dx = -w * 0.55 * (1 - t);
    final dy = h * 0.65 * (1 - t);
    return Positioned.fill(
      child: Opacity(
        opacity: _starFade.value,
        child: Transform.translate(
          offset: Offset(dx, dy),
          child: Image.asset(
            'assets/images/logo_star.png',
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    final v = _title.value;
    return Opacity(
      opacity: v,
      child: Transform.translate(
        offset: Offset(0, 18 * (1 - v)),
        child: Text(
          'IMPACT-365',
          style: AppText.display.copyWith(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildTagline(BuildContext context) {
    final v = _tagline.value;
    return Opacity(
      opacity: v,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 28 * v, height: 1.5, color: AppColors.gold),
          const SizedBox(width: 10),
          Text(
            context.l10n.appTagline,
            style: AppText.bodyLarge.copyWith(color: AppColors.gold),
          ),
          const SizedBox(width: 10),
          Container(width: 28 * v, height: 1.5, color: AppColors.gold),
        ],
      ),
    );
  }
}
