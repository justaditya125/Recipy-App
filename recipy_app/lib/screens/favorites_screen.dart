import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:provider/provider.dart';
import 'package:recipy_app/stores/recipe_store.dart';
import 'package:recipy_app/widgets/recipe_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions using MediaQuery
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;
    final keyboardHeight = mediaQuery.viewInsets.bottom;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Favorite Recipes',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: GestureDetector(
        // Hide keyboard when tapping anywhere on the screen
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Padding(
          // Adjust padding when keyboard is visible
          padding: EdgeInsets.only(bottom: keyboardHeight),
          child: Observer(
            builder: (context) {
              final recipeStore = Provider.of<RecipeStore>(context);
              return recipeStore.favoriteRecipes.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.favorite_border,
                            size: 64,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'No favorite recipes yet',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Tap the heart icon on recipes to add them here',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    )
                  : LayoutBuilder(
                      builder: (context, constraints) {
                        // Calculate adaptive aspect ratio based on screen size
                        final aspectRatio = constraints.maxWidth > 600 
                            ? 1.1 // Larger ratio for tablets
                            : 0.95; // Standard ratio for phones
                        
                        return GridView.builder(
                          padding: EdgeInsets.all(screenWidth * 0.04), // Responsive padding
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: constraints.maxWidth > 600 ? 3 : 2, // 3 columns on tablets
                            childAspectRatio: constraints.maxWidth > 600 ? 1.4 : 1.2, // Increased from 1.1 to 1.2
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                          ),
                          itemCount: recipeStore.favoriteRecipes.length,
                          itemBuilder: (context, index) {
                            return AnimatedCard(
                              index: index,
                              child: RecipeCard(
                                recipe: recipeStore.favoriteRecipes[index],
                                showAnimation: false,
                              ),
                            );
                          },
                        );
                      },
                    );
            },
          ),
        ),
      ),
    );
  }
}

class HoverableIconButton extends StatefulWidget {
  final Icon icon;
  final VoidCallback onPressed;

  const HoverableIconButton({
    Key? key,
    required this.icon,
    required this.onPressed,
  }) : super(key: key);

  @override
  State<HoverableIconButton> createState() => _HoverableIconButtonState();
}

class _HoverableIconButtonState extends State<HoverableIconButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: IconButton(
        icon: widget.icon,
        onPressed: widget.onPressed,
        splashRadius: _isHovered ? 24 : 20,
      ),
    );
  }
}

class AnimatedCard extends StatefulWidget {
  final int index;
  final Widget child;

  const AnimatedCard({
    Key? key,
    required this.index,
    required this.child,
  }) : super(key: key);

  @override
  State<AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard> with SingleTickerProviderStateMixin {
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
      curve: Curves.easeOut,
    );
    
    // Stagger the animations
    Future.delayed(
      Duration(milliseconds: widget.index * 100),
      () {
        if (mounted) {
          _controller.forward();
        }
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 50 * (1 - _animation.value)),
          child: Opacity(
            opacity: _animation.value,
            child: Transform.scale(
              scale: 0.9 + (0.1 * _animation.value),
              child: child,
            ),
          ),
        );
      },
      child: widget.child,
    );
  }
}