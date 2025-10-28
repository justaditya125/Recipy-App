import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:share_plus/share_plus.dart';
import 'package:provider/provider.dart';
import 'package:recipy_app/models/recipe.dart';
import 'package:recipy_app/stores/recipe_store.dart';
import 'package:recipy_app/widgets/ingredient_list.dart';
import 'package:recipy_app/widgets/step_by_step_view.dart';
import 'package:recipy_app/widgets/rating_widget.dart';

class RecipeDetailScreen extends StatefulWidget {
  final Recipe recipe;

  const RecipeDetailScreen({
    Key? key,
    required this.recipe,
  }) : super(key: key);

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));
    
    // Start animation
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _shareRecipe() {
    final String recipeText = '''
${widget.recipe.title}

${widget.recipe.description}

Cooking Time: ${widget.recipe.cookingTime} minutes
Cuisine: ${widget.recipe.cuisine}
Difficulty: ${widget.recipe.difficulty}
Rating: ${widget.recipe.rating}/5

Ingredients:
${widget.recipe.ingredients.join('\n')}

Instructions:
${widget.recipe.instructions.asMap().entries.map((entry) => '${entry.key + 1}. ${entry.value}').join('\n')}

Shared from Recipe Book App
''';

    Share.share(recipeText);
  }

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions using MediaQuery
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;
    final keyboardHeight = mediaQuery.viewInsets.bottom;
    
    return Scaffold(
      body: GestureDetector(
        // Hide keyboard when tapping anywhere on the screen
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Padding(
          // Adjust padding when keyboard is visible
          padding: EdgeInsets.only(bottom: keyboardHeight),
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                backgroundColor: Theme.of(context).colorScheme.primary,
                expandedHeight: screenHeight * 0.3, // Responsive height (30% of screen height)
                pinned: true,
                actions: [
                  Observer(
                    builder: (context) {
                      final recipeStore = Provider.of<RecipeStore>(context);
                      final isFavorite = recipeStore.favoriteRecipes.contains(widget.recipe);
                      return HoverableIconButton(
                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite 
                              ? Theme.of(context).colorScheme.secondary 
                              : Colors.white,
                        ),
                        onPressed: () {
                          recipeStore.toggleFavorite(widget.recipe);
                        },
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.share, color: Colors.white),
                    onPressed: _shareRecipe,
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    widget.recipe.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  background: widget.recipe.imageUrl.startsWith('http') 
                      ? Image.network(
                          widget.recipe.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey[300],
                              child: const Icon(Icons.error),
                            );
                          },
                        )
                      : Image.asset(
                          widget.recipe.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey[300],
                              child: const Icon(Icons.error),
                            );
                          },
                        ),
                ),
              ),
              SliverToBoxAdapter(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Padding(
                      padding: EdgeInsets.all(screenWidth * 0.04), // Responsive padding
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: screenWidth * 0.03, // Responsive padding
                                  vertical: screenHeight * 0.008, // Responsive padding
                                ),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  widget.recipe.cuisine,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.access_time,
                                    size: screenWidth * 0.04, // Responsive icon size
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                                  SizedBox(width: screenWidth * 0.01), // Responsive spacing
                                  Text(
                                    '${widget.recipe.cookingTime} min',
                                    style: TextStyle(
                                      fontSize: screenWidth * 0.04, // Responsive font size
                                      color: Theme.of(context).colorScheme.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: screenHeight * 0.02), // Responsive spacing
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                widget.recipe.difficulty,
                                style: TextStyle(
                                  fontSize: screenWidth * 0.04, // Responsive font size
                                  fontWeight: FontWeight.w500,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                              RatingWidget(rating: widget.recipe.rating),
                            ],
                          ),
                          SizedBox(height: screenHeight * 0.03), // Responsive spacing
                          const Divider(),
                          SizedBox(height: screenHeight * 0.02), // Responsive spacing
                          IngredientList(ingredients: widget.recipe.ingredients),
                          SizedBox(height: screenHeight * 0.03), // Responsive spacing
                          const Divider(),
                          SizedBox(height: screenHeight * 0.02), // Responsive spacing
                          StepByStepView(steps: widget.recipe.instructions),
                          SizedBox(height: screenHeight * 0.03), // Responsive spacing
                          const Divider(),
                          SizedBox(height: screenHeight * 0.02), // Responsive spacing
                          Text(
                            'Nutrition Information',
                            style: TextStyle(
                              fontSize: screenWidth * 0.05, // Responsive font size
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.015), // Responsive spacing
                          Wrap(
                            spacing: screenWidth * 0.03, // Responsive spacing
                            runSpacing: screenHeight * 0.01, // Responsive spacing
                            children: widget.recipe.nutrition.entries
                                .map(
                                  (entry) => Chip(
                                    label: Text('${entry.key}: ${entry.value}'),
                                    backgroundColor: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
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