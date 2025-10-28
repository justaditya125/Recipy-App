import 'package:flutter/material.dart';

class CuisineTag extends StatefulWidget {
  final String cuisine;
  final bool isSelected;
  final VoidCallback onTap;

  const CuisineTag({
    Key? key,
    required this.cuisine,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  State<CuisineTag> createState() => _CuisineTagState();
}

class _CuisineTagState extends State<CuisineTag> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _hoverAnimation;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.0,
    ).animate(_controller);
    
    _hoverAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onHover(bool isHovered) {
    setState(() {
      _isHovered = isHovered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _onHover(true),
      onExit: (_) => _onHover(false),
      child: GestureDetector(
        onTap: () {
          _controller.forward().then((_) {
            _controller.reverse();
          });
          widget.onTap();
        },
        child: ScaleTransition(
          scale: _isHovered ? _hoverAnimation : _scaleAnimation,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: widget.isSelected 
                  ? Theme.of(context).colorScheme.primary 
                  : Theme.of(context).inputDecorationTheme.fillColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: widget.isSelected 
                    ? Theme.of(context).colorScheme.primary 
                    : Colors.grey.withOpacity(0.3),
              ),
              boxShadow: _isHovered
                  ? [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 1,
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : [],
            ),
            child: Text(
              widget.cuisine,
              style: TextStyle(
                color: widget.isSelected 
                    ? Colors.white 
                    : Theme.of(context).colorScheme.primary,
                fontWeight: widget.isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }
}