import 'package:flutter_test/flutter_test.dart';
import 'package:recipy_app/stores/recipe_store.dart';
import 'package:recipy_app/models/recipe.dart';

void main() {
  group('RecipeStore', () {
    late RecipeStore recipeStore;

    setUp(() {
      recipeStore = RecipeStore();
      // Initialize with mock data
      recipeStore.initializeMockData();
    });

    test('initial state has recipes', () {
      expect(recipeStore.recipes, isNotEmpty);
    });

    test('initial state has no favorite recipes', () {
      expect(recipeStore.favoriteRecipes, isEmpty);
    });

    test('initial search term is empty', () {
      expect(recipeStore.searchTerm, '');
    });

    test('initial selected cuisine is All', () {
      expect(recipeStore.selectedCuisine, 'All');
    });

    test('toggle favorite adds recipe to favorites', () {
      final recipe = recipeStore.recipes.first;
      expect(recipeStore.favoriteRecipes, isEmpty);
      
      recipeStore.toggleFavorite(recipe);
      expect(recipeStore.favoriteRecipes, contains(recipe));
    });

    test('toggle favorite removes recipe from favorites', () {
      final recipe = recipeStore.recipes.first;
      
      // Add to favorites
      recipeStore.toggleFavorite(recipe);
      expect(recipeStore.favoriteRecipes, contains(recipe));
      
      // Remove from favorites
      recipeStore.toggleFavorite(recipe);
      expect(recipeStore.favoriteRecipes, isEmpty);
    });

    test('set search term updates search term', () {
      recipeStore.setSearchTerm('pizza');
      expect(recipeStore.searchTerm, 'pizza');
    });

    test('set selected cuisine updates selected cuisine', () {
      recipeStore.setSelectedCuisine('Italian');
      expect(recipeStore.selectedCuisine, 'Italian');
    });

    test('filtered recipes returns results', () {
      final results = recipeStore.filteredRecipes;
      expect(results, isNotEmpty);
    });

    test('search filters recipes by title', () {
      recipeStore.setSearchTerm('pizza');
      final results = recipeStore.filteredRecipes;
      expect(results, isNotEmpty);
    });

    test('cuisine filter works correctly', () {
      recipeStore.setSelectedCuisine('Italian');
      final results = recipeStore.filteredRecipes;
      expect(results, isNotEmpty);
      
      // All results should be Italian cuisine
      for (final recipe in results) {
        expect(recipe.cuisine.toLowerCase(), 'italian');
      }
    });
  });
}