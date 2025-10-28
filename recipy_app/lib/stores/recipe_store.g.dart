// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$RecipeStore on _RecipeStore, Store {
  Computed<ObservableList<Recipe>>? _$filteredRecipesComputed;

  @override
  ObservableList<Recipe> get filteredRecipes =>
      (_$filteredRecipesComputed ??= Computed<ObservableList<Recipe>>(
        () => super.filteredRecipes,
        name: '_RecipeStore.filteredRecipes',
      )).value;
  Computed<ObservableList<Recipe>>? _$favoriteFilteredRecipesComputed;

  @override
  ObservableList<Recipe> get favoriteFilteredRecipes =>
      (_$favoriteFilteredRecipesComputed ??= Computed<ObservableList<Recipe>>(
        () => super.favoriteFilteredRecipes,
        name: '_RecipeStore.favoriteFilteredRecipes',
      )).value;

  late final _$recipesAtom = Atom(
    name: '_RecipeStore.recipes',
    context: context,
  );

  @override
  ObservableList<Recipe> get recipes {
    _$recipesAtom.reportRead();
    return super.recipes;
  }

  @override
  set recipes(ObservableList<Recipe> value) {
    _$recipesAtom.reportWrite(value, super.recipes, () {
      super.recipes = value;
    });
  }

  late final _$favoriteRecipesAtom = Atom(
    name: '_RecipeStore.favoriteRecipes',
    context: context,
  );

  @override
  ObservableList<Recipe> get favoriteRecipes {
    _$favoriteRecipesAtom.reportRead();
    return super.favoriteRecipes;
  }

  @override
  set favoriteRecipes(ObservableList<Recipe> value) {
    _$favoriteRecipesAtom.reportWrite(value, super.favoriteRecipes, () {
      super.favoriteRecipes = value;
    });
  }

  late final _$searchTermAtom = Atom(
    name: '_RecipeStore.searchTerm',
    context: context,
  );

  @override
  String get searchTerm {
    _$searchTermAtom.reportRead();
    return super.searchTerm;
  }

  @override
  set searchTerm(String value) {
    _$searchTermAtom.reportWrite(value, super.searchTerm, () {
      super.searchTerm = value;
    });
  }

  late final _$selectedCuisineAtom = Atom(
    name: '_RecipeStore.selectedCuisine',
    context: context,
  );

  @override
  String get selectedCuisine {
    _$selectedCuisineAtom.reportRead();
    return super.selectedCuisine;
  }

  @override
  set selectedCuisine(String value) {
    _$selectedCuisineAtom.reportWrite(value, super.selectedCuisine, () {
      super.selectedCuisine = value;
    });
  }

  late final _$_RecipeStoreActionController = ActionController(
    name: '_RecipeStore',
    context: context,
  );

  @override
  void setSearchTerm(String term) {
    final _$actionInfo = _$_RecipeStoreActionController.startAction(
      name: '_RecipeStore.setSearchTerm',
    );
    try {
      return super.setSearchTerm(term);
    } finally {
      _$_RecipeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setSelectedCuisine(String cuisine) {
    final _$actionInfo = _$_RecipeStoreActionController.startAction(
      name: '_RecipeStore.setSelectedCuisine',
    );
    try {
      return super.setSelectedCuisine(cuisine);
    } finally {
      _$_RecipeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void toggleFavorite(Recipe recipe) {
    final _$actionInfo = _$_RecipeStoreActionController.startAction(
      name: '_RecipeStore.toggleFavorite',
    );
    try {
      return super.toggleFavorite(recipe);
    } finally {
      _$_RecipeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void initializeMockData() {
    final _$actionInfo = _$_RecipeStoreActionController.startAction(
      name: '_RecipeStore.initializeMockData',
    );
    try {
      return super.initializeMockData();
    } finally {
      _$_RecipeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
recipes: ${recipes},
favoriteRecipes: ${favoriteRecipes},
searchTerm: ${searchTerm},
selectedCuisine: ${selectedCuisine},
filteredRecipes: ${filteredRecipes},
favoriteFilteredRecipes: ${favoriteFilteredRecipes}
    ''';
  }
}
