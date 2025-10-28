import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:provider/provider.dart';
import 'package:recipy_app/models/recipe.dart';
import 'package:recipy_app/stores/recipe_store.dart';
import 'package:recipy_app/screens/recipe_detail_screen.dart';

class RecipeCard extends StatefulWidget {
  final Recipe recipe;
  final bool showAnimation;

  const RecipeCard({
    Key? key,
    required this.recipe,
    this.showAnimation = true,
  }) : super(key: key);

  @override
  State<RecipeCard> createState() => _RecipeCardState();
}

class _RecipeCardState extends State<RecipeCard> with TickerProviderStateMixin {
  late AnimationController _hoverController;
  late Animation<double> _hoverAnimation;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _hoverController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    
    _hoverAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _hoverController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _hoverController.dispose();
    super.dispose();
  }

  void _onHover(bool isHovered) {
    setState(() {
      _isHovered = isHovered;
      if (isHovered) {
        _hoverController.forward();
      } else {
        _hoverController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Wrap with a constrained box to ensure minimum size
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 180, minWidth: 120), // Increased minimum size constraints
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Calculate responsive sizes based on card constraints
          final cardHeight = constraints.maxHeight;
          final cardWidth = constraints.maxWidth;
          
          // Ensure we have valid dimensions
          if (cardHeight <= 0 || cardWidth <= 0) {
            // Fallback for invalid constraints
            return const SizedBox.shrink();
          }
          
          // Calculate proportions with safety margins
          final imageHeight = (cardHeight * 0.35).clamp(45.0, 90.0); // Increased image height proportion and clamps
          final textSize = (cardWidth * 0.022).clamp(9.0, 15.0); // Slightly increased text size
          final iconSize = (cardWidth * 0.038).clamp(13.0, 22.0); // Slightly increased icon size
          
          Widget cardContent = MouseRegion(
            onEnter: (_) => _onHover(true),
            onExit: (_) => _onHover(false),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RecipeDetailScreen(recipe: widget.recipe),
                  ),
                );
              },
              child: Card(
                elevation: _isHovered ? 8 : 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min, // Prevent expansion beyond content
                  children: [
                    // Recipe image section
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                      child: widget.recipe.imageUrl.startsWith('http') 
                          ? Image.network(
                              widget.recipe.imageUrl,
                              height: imageHeight,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  height: imageHeight,
                                  color: Colors.grey[300],
                                  child: const Icon(Icons.error),
                                );
                              },
                            )
                          : Image.asset(
                              widget.recipe.imageUrl,
                              height: imageHeight,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  height: imageHeight,
                                  color: Colors.grey[300],
                                  child: const Icon(Icons.error),
                                );
                              },
                            ),
                    ),
                    // Content section with overflow protection
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.all(cardWidth * 0.015), // Responsive padding
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Title with overflow protection
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.recipe.title,
                                    style: TextStyle(
                                      fontSize: textSize * 1.2,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Observer(
                                  builder: (context) {
                                    final recipeStore = Provider.of<RecipeStore>(context);
                                    final isFavorite = recipeStore.favoriteRecipes.contains(widget.recipe);
                                    return HoverableIconButton(
                                      icon: Icon(
                                        isFavorite ? Icons.favorite : Icons.favorite_border,
                                        color: isFavorite 
                                            ? Theme.of(context).colorScheme.secondary 
                                            : null,
                                        size: iconSize,
                                      ),
                                      onPressed: () {
                                        recipeStore.toggleFavorite(widget.recipe);
                                      },
                                    );
                                  },
                                ),
                              ],
                            ),
                            SizedBox(height: cardHeight * 0.005),
                            // Description with strict overflow control
                            Expanded(
                              child: Text(
                                widget.recipe.description,
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: textSize,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            SizedBox(height: cardHeight * 0.005),
                            // Bottom info row with size constraints
                            SizedBox(
                              height: cardHeight * 0.18, // Increased height for bottom row
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: cardWidth * 0.01,
                                      vertical: cardHeight * 0.003,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      widget.recipe.cuisine,
                                      style: TextStyle(
                                        fontSize: textSize * 0.8,
                                        fontWeight: FontWeight.w500,
                                        color: Theme.of(context).colorScheme.primary,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.access_time,
                                        size: iconSize * 0.7,
                                        color: Theme.of(context).colorScheme.primary,
                                      ),
                                      SizedBox(width: cardWidth * 0.005),
                                      Text(
                                        '${widget.recipe.cookingTime} min',
                                        style: TextStyle(
                                          fontSize: textSize * 0.8,
                                          color: Theme.of(context).colorScheme.primary,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );

          // Add animation if requested
          if (widget.showAnimation) {
            return TweenAnimationBuilder(
              tween: Tween<double>(begin: 0, end: 1),
              duration: const Duration(milliseconds: 500),
              builder: (context, value, child) {
                return Transform.scale(
                  scale: value,
                  child: Opacity(
                    opacity: value,
                    child: ScaleTransition(
                      scale: _hoverAnimation,
                      child: child,
                    ),
                  ),
                );
              },
              child: cardContent,
            );
          }

          return ScaleTransition(
            scale: _hoverAnimation,
            child: cardContent,
          );
        },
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