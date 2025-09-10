import 'dart:async';
import 'package:flutter/material.dart';

class RoundIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onPressed;          // for single tap
  final VoidCallback? onLongPressRepeat; // for continuous increment/decrement

  const RoundIconButton({
    Key? key,
    required this.icon,
    required this.onPressed,
    this.onLongPressRepeat,
  }) : super(key: key);

  @override
  _RoundIconButtonState createState() => _RoundIconButtonState();
}

class _RoundIconButtonState extends State<RoundIconButton> {
  Timer? _timer;
  bool _isPressed = false;

  // 🔧 Configurable timing values
  static const Duration _initialDelay = Duration(milliseconds: 500);
  static const Duration _repeatInterval = Duration(milliseconds: 120);

  void _startLongPress() {
    setState(() {
      _isPressed = true;
    });

    Future.delayed(_initialDelay, () {
      if (!mounted || !_isPressed) return;
      _timer = Timer.periodic(_repeatInterval, (_) {
        if (widget.onLongPressRepeat != null) {
          widget.onLongPressRepeat!();
        }
      });
    });
  }

  void _stopLongPress() {
    setState(() {
      _isPressed = false;
    });
    _timer?.cancel();
    _timer = null;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onPressed,                 // Single tap
      onLongPressStart: (_) => _startLongPress(),
      onLongPressEnd: (_) => _stopLongPress(),
      child: AnimatedScale(
        scale: _isPressed ? 1.2 : 1.0,         // Visual feedback
        duration: const Duration(milliseconds: 150),
        child: RawMaterialButton(
          elevation: 6.0,
          constraints: const BoxConstraints.tightFor(
            width: 56.0,
            height: 56.0,
          ),
          shape: const CircleBorder(),
          fillColor: const Color(0xFF4C4F5E),
          child: Icon(widget.icon),
          onPressed: () {}, // must exist, but tap is handled by GestureDetector
        ),
      ),
    );
  }
}
