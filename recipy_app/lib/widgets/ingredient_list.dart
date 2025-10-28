import 'package:flutter/material.dart';

class IngredientList extends StatefulWidget {
  final List<String> ingredients;

  const IngredientList({
    Key? key,
    required this.ingredients,
  }) : super(key: key);

  @override
  State<IngredientList> createState() => _IngredientListState();
}

class _IngredientListState extends State<IngredientList> with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<Offset>> _slideAnimations;
  late List<Animation<double>> _fadeAnimations;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _controllers = List.generate(
      widget.ingredients.length,
      (index) => AnimationController(
        duration: Duration(milliseconds: 300 + (index * 50)),
        vsync: this,
      ),
    );
    
    _slideAnimations = List.generate(
      widget.ingredients.length,
      (index) => Tween<Offset>(
        begin: const Offset(-0.1, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _controllers[index],
        curve: Curves.easeOut,
      )),
    );
    
    _fadeAnimations = List.generate(
      widget.ingredients.length,
      (index) => CurvedAnimation(
        parent: _controllers[index],
        curve: Curves.easeOut,
      ),
    );
    
    // Start animations with staggered delay
    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(
        Duration(milliseconds: 200 + (i * 50)),
        () {
          if (i < _controllers.length && mounted) {
            _controllers[i].forward();
          }
        },
      );
    }
  }

  @override
  void didUpdateWidget(covariant IngredientList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.ingredients.length != widget.ingredients.length) {
      // Dispose old controllers
      for (var controller in _controllers) {
        controller.dispose();
      }
      // Initialize new animations
      _initializeAnimations();
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ingredients',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 12),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.ingredients.length,
          itemBuilder: (context, index) {
            return SlideTransition(
              position: _slideAnimations[index],
              child: FadeTransition(
                opacity: _fadeAnimations[index],
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.check_circle,
                        color: Theme.of(context).colorScheme.secondary,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.ingredients[index],
                          style: const TextStyle(
                            fontSize: 16,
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
      ],
    );
  }
}