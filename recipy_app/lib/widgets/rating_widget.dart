import 'package:flutter/material.dart';

class RatingWidget extends StatefulWidget {
  final double rating;
  final int maxRating;

  const RatingWidget({
    Key? key,
    required this.rating,
    this.maxRating = 5,
  }) : super(key: key);

  @override
  State<RatingWidget> createState() => _RatingWidgetState();
}

class _RatingWidgetState extends State<RatingWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );
    
    // Start animation with a small delay
    Future.delayed(const Duration(milliseconds: 100), () {
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(widget.maxRating, (index) {
          return Icon(
            index < widget.rating ? Icons.star : Icons.star_border,
            color: index < widget.rating 
                ? Theme.of(context).colorScheme.secondary 
                : Colors.grey,
            size: 20,
          );
        }),
      ),
    );
  }
}