import 'package:flutter/material.dart';

class NewSwiper extends StatefulWidget {
  final VoidCallback callback;
  final bool isStart;

  const NewSwiper({
    super.key,
    required this.callback,
    this.isStart = true,
  });

  @override
  State<NewSwiper> createState() => _NewSwiperState();
}

class _NewSwiperState extends State<NewSwiper>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  double _dragPosition = 0.0;
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (_isCompleted) return;

    setState(() {
      _dragPosition += details.delta.dx;
      if (widget.isStart) {
        _dragPosition = _dragPosition.clamp(0.0, double.infinity);
      } else {
        _dragPosition = _dragPosition.clamp(double.negativeInfinity, 0.0);
      }
    });

    // Check if swiped enough to complete
    final threshold = 200.0;
    if (widget.isStart && _dragPosition >= threshold) {
      _completeSwipe();
    } else if (!widget.isStart && _dragPosition <= -threshold) {
      _completeSwipe();
    }
  }

  void _onPanEnd(DragEndDetails details) {
    if (_isCompleted) return;

    // Reset if not completed
    setState(() {
      _dragPosition = 0.0;
    });
  }

  void _completeSwipe() {
    if (_isCompleted) return;

    setState(() {
      _isCompleted = true;
    });

    _controller.forward().then((_) {
      widget.callback();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: _onPanUpdate,
      onPanEnd: _onPanEnd,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(28),
        ),
        child: Stack(
          children: [
            // Background track
            Container(
              decoration: BoxDecoration(
                color: _isCompleted ? Colors.green : Colors.grey[300],
                borderRadius: BorderRadius.circular(28),
              ),
            ),
            // Draggable thumb
            AnimatedPositioned(
              duration: const Duration(milliseconds: 100),
              left: widget.isStart
                  ? _dragPosition.clamp(0.0, double.infinity)
                  : null,
              right: widget.isStart
                  ? null
                  : (-_dragPosition).clamp(0.0, double.infinity),
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: _isCompleted ? Colors.green[700] : Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  widget.isStart ? Icons.arrow_forward : Icons.arrow_back,
                  color: _isCompleted ? Colors.white : Colors.grey[700],
                ),
              ),
            ),
            // Text overlay
            Center(
              child: Text(
                _isCompleted
                    ? 'Completed!'
                    : widget.isStart
                        ? 'Swipe to complete →'
                        : '← Swipe to complete',
                style: TextStyle(
                  color: _isCompleted ? Colors.white : Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

