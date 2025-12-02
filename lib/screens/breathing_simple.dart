import 'package:flutter/material.dart';

/// Simple breathing screen without Flame (for immediate testing)
/// This version uses pure Flutter animations
class BreathingSimpleScreen extends StatefulWidget {
  const BreathingSimpleScreen({super.key});

  @override
  State<BreathingSimpleScreen> createState() => _BreathingSimpleScreenState();
}

class _BreathingSimpleScreenState extends State<BreathingSimpleScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isBreathing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.3).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startBreathing() {
    setState(() {
      _isBreathing = true;
    });
    _controller.repeat(reverse: true);
  }

  void _stopBreathing() {
    setState(() {
      _isBreathing = false;
    });
    _controller.stop();
    _controller.reset();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPressStart: (_) => _startBreathing(),
      onLongPressEnd: (_) => _stopBreathing(),
      onLongPressCancel: () => _stopBreathing(),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF8A9A5B).withOpacity(0.3), // Sage Green
              const Color(0xFFA67C52).withOpacity(0.3), // Soft Brown
            ],
          ),
        ),
        child: Stack(
          children: [
            // Avatar in center
            Center(
              child: AnimatedBuilder(
                animation: _scaleAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _scaleAnimation.value,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _isBreathing
                            ? const Color(0xFFA67C52) // Brown when breathing
                            : const Color(0xFF8A9A5B), // Green when idle
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Eyes (closed lines)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 20,
                                  height: 3,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 30),
                                Container(
                                  width: 20,
                                  height: 3,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                            const SizedBox(height: 30),
                            // Smile
                            Container(
                              width: 40,
                              height: 20,
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: Colors.white,
                                    width: 3,
                                  ),
                                ),
                                borderRadius: const BorderRadius.vertical(
                                  bottom: Radius.circular(20),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Instruction overlay
            Positioned(
              bottom: 100,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _isBreathing ? '호흡 중...' : '화면을 길게 눌러 호흡하세요',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
