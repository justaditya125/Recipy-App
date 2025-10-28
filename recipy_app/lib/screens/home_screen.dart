import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:provider/provider.dart';
import 'package:recipy_app/stores/recipe_store.dart';
import 'package:recipy_app/stores/auth_store.dart';
import 'package:recipy_app/widgets/recipe_card.dart';
import 'package:recipy_app/widgets/search_bar.dart';
import 'package:recipy_app/widgets/cuisine_tag.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _cuisines = [
    'All',
    'Italian',
    'Indian',
    'American',
    'Mexican',
    'Chinese',
    'Thai'
  ];
  


  @override
  void initState() {
    super.initState();
    // Initialize mock data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final recipeStore = Provider.of<RecipeStore>(context, listen: false);
      recipeStore.initializeMockData();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final recipeStore = Provider.of<RecipeStore>(context, listen: false);
    recipeStore.setSearchTerm(_searchController.text);
  }

  void _resetFilters(RecipeStore recipeStore) {
    recipeStore.setSearchTerm('');
    recipeStore.setSelectedCuisine('All');
    _searchController.clear();
  }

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
          'Recipe Book',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          HoverableIconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.pushNamed(context, '/favorites');
            },
          ),
          PopupMenuButton(
            icon: const Icon(Icons.more_vert),
            itemBuilder: (context) => [
              PopupMenuItem(
                child: const Text('Logout'),
                onTap: () {
                  // Delay to allow the popup to close
                  Future.delayed(const Duration(milliseconds: 100), () {
                    final authStore = Provider.of<AuthStore>(context, listen: false);
                    authStore.logout();
                    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                  });
                },
              ),
            ],
          ),
        ],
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
              final filteredRecipes = recipeStore.filteredRecipes;
              
              return Column(
                children: [
                  CustomSearchBar(
                    hintText: 'Search recipes...',
                    controller: _searchController,
                    onClear: () {
                      _searchController.clear();
                      recipeStore.setSearchTerm('');
                    },
                    onChanged: (value) {
                      recipeStore.setSearchTerm(value);
                    },
                  ),
                  SizedBox(
                    height: screenHeight * 0.05, // Responsive height
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04), // Responsive padding
                      children: _cuisines
                          .map((cuisine) => CuisineTag(
                                cuisine: cuisine,
                                isSelected: recipeStore.selectedCuisine == cuisine,
                                onTap: () {
                                  recipeStore.setSelectedCuisine(cuisine);
                                },
                              ))
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: screenHeight * 0.05, // Responsive height
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04), // Responsive padding
                      children: [
                        TextButton(
                          onPressed: () => _resetFilters(recipeStore),
                          child: const Text('Reset Filters'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: filteredRecipes.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.search_off,
                                  size: 64,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  'No recipes found',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Try adjusting your search or filter',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),

                              ],
                            ),
                          )
                        : LayoutBuilder(
                            builder: (context, constraints) {
                              // Calculate adaptive aspect ratio based on screen size
                              // Increased aspect ratio to provide more vertical space
                              final aspectRatio = constraints.maxWidth > 600 
                                  ? 1.4 // Even larger ratio for tablets
                                  : 1.2; // Increased from 1.1 to 1.2 for phones
                              
                              return GridView.builder(
                                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04), // Responsive padding
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: constraints.maxWidth > 600 ? 3 : 2, // 3 columns on tablets
                                  childAspectRatio: aspectRatio,
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                ),
                                itemCount: filteredRecipes.length,
                                itemBuilder: (context, index) {
                                  return AnimatedCard(
                                    index: index,
                                    child: RecipeCard(
                                      recipe: filteredRecipes[index],
                                      showAnimation: false,
                                    ),
                                  );
                                },
                              );
                            },
                          )),

                ],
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