import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:math' as math;
import 'package:codex_app/gen_l10n/app_localizations.dart';

class MatchDialog extends StatelessWidget {
  final Map<String, dynamic> user;
  final String Function(String) maskName;
  final AnimationController animationController;
  final AppLocalizations l10n;
  final VoidCallback onContinue;
  final VoidCallback onSendMessage;

  const MatchDialog({
    super.key,
    required this.user,
    required this.maskName,
    required this.animationController,
    required this.l10n,
    required this.onContinue,
    required this.onSendMessage,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentUser = FirebaseAuth.instance.currentUser;
    final currentUserPic =
        currentUser?.photoURL ?? 'https://picsum.photos/150';

    return ScaleTransition(
      scale: CurvedAnimation(
          parent: animationController, curve: Curves.elasticOut),
      child: Container(
        color: Colors.black54, // Dark overlay for better focus
        alignment: Alignment.center,
        child: AlertDialog(
          backgroundColor: Colors.transparent,
          contentPadding: EdgeInsets.zero,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20),
          content: Container(
            width: double.maxFinite,
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF7C4DFF).withOpacity(0.98),
                  const Color(0xFFDD2476).withOpacity(0.98),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFDD2476).withOpacity(0.5),
                  blurRadius: 30,
                  spreadRadius: 5,
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [Colors.white, Colors.white70],
                  ).createShader(bounds),
                  child: Text(
                    l10n.itsAMatch,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 42,
                      letterSpacing: -1,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.matchedWith(maskName(user['name'] ?? 'İsimsiz')),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
                const SizedBox(height: 40),
                // Overlapping Avatars
                SizedBox(
                  height: 140,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      _buildProfileAvatar(currentUserPic, -0.05),
                      Padding(
                        padding: const EdgeInsets.only(left: 80),
                        child: _buildProfileAvatar(user['profilePic'], 0.05),
                       ),
                      const Positioned(
                        bottom: 0,
                        child: Icon(Icons.favorite_rounded, color: Colors.white, size: 50),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Icebreaker Box
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.18),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.forum_outlined, color: Colors.yellowAccent, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          l10n.icebreakerPrompt,
                          style: GoogleFonts.outfit(
                            color: Colors.white.withOpacity(0.95),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            height: 1.45,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                // Action Buttons (Glassy)
                _buildMatchButton(
                  text: l10n.writeMessage,
                  onPressed: onSendMessage,
                  isPrimary: true,
                ),
                const SizedBox(height: 16),
                _buildMatchButton(
                  text: l10n.keepSwiping,
                  onPressed: onContinue,
                  isPrimary: false,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMatchButton({required String text, required VoidCallback onPressed, required bool isPrimary}) {
    return Container(
      width: double.maxFinite,
      height: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: isPrimary ? Colors.white : Colors.black.withOpacity(0.1),
        border: isPrimary ? null : Border.all(color: Colors.white24),
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        child: Text(
          text,
          style: GoogleFonts.outfit(
            color: isPrimary ? const Color(0xFFDD2476) : Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildProfileAvatar(String? imageUrl, double rotation) {
    return RotationTransition(
      turns: Tween(begin: 0.0, end: rotation).animate(animationController),
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, -0.5),
          end: Offset.zero,
        ).animate(CurvedAnimation(
            parent: animationController, curve: Curves.easeOut)),
        child: CircleAvatar(
          radius: 60.0,
          backgroundColor: Colors.white,
          child: CircleAvatar(
            radius: 56.0,
            backgroundImage: CachedNetworkImageProvider(
              imageUrl ?? "https://picsum.photos/150",
            ),
          ),
        ),
      ),
    );
  }
}

class ConfettiOverlay extends StatefulWidget {
  const ConfettiOverlay({super.key});

  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_ConfettiParticle> _particles = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    final random = math.Random();
    for (int i = 0; i < 40; i++) {
      _particles.add(_ConfettiParticle(random));
    }

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: _ConfettiPainter(_particles, _controller.value),
          );
        },
      ),
    );
  }
}

class _ConfettiParticle {
  late Color color;
  late double x;
  late double y;
  late double size;
  late double speed;
  late double angle;
  late double rotationSpeed;

  _ConfettiParticle(math.Random random) {
    color = [
      Colors.white,
      Colors.yellowAccent,
      Colors.lightBlueAccent,
      Colors.pinkAccent
    ][random.nextInt(4)];
    x = random.nextDouble() * 300 - 150;
    y = random.nextDouble() * -200 - 50;
    size = random.nextDouble() * 6 + 4;
    speed = random.nextDouble() * 2 + 2;
    angle = random.nextDouble() * 2 * math.pi;
    rotationSpeed = random.nextDouble() * 0.2 - 0.1;
  }
}

class _ConfettiPainter extends CustomPainter {
  final List<_ConfettiParticle> particles;
  final double progress;

  _ConfettiPainter(this.particles, this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    for (var particle in particles) {
      final double currentY =
          particle.y + (progress * 600 * particle.speed * 0.5);
      final double currentX =
          particle.x + math.sin(progress * 10 + particle.angle) * 20;

      if (currentY > size.height + 150) continue;

      final paint = Paint()
        ..color = particle.color.withOpacity((1 - progress).clamp(0.0, 1.0));

      canvas.save();
      canvas.translate(center.dx + currentX, center.dy + currentY);
      canvas.rotate(progress * 10 * particle.rotationSpeed + particle.angle);
      canvas.drawRect(
        Rect.fromCenter(
            center: Offset.zero, width: particle.size, height: particle.size),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
