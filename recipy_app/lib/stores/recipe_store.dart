import 'package:mobx/mobx.dart';
import 'package:recipy_app/models/recipe.dart';

part 'recipe_store.g.dart';

class RecipeStore = _RecipeStore with _$RecipeStore;

abstract class _RecipeStore with Store {
  @observable
  ObservableList<Recipe> recipes = ObservableList<Recipe>();

  @observable
  ObservableList<Recipe> favoriteRecipes = ObservableList<Recipe>();

  @observable
  String searchTerm = '';

  @observable
  String selectedCuisine = 'All';



  @action
  void setSearchTerm(String term) {
    searchTerm = term;
  }

  @action
  void setSelectedCuisine(String cuisine) {
    selectedCuisine = cuisine;
    print('Selected cuisine set to: $cuisine');
  }



  @action
  void toggleFavorite(Recipe recipe) {
    if (favoriteRecipes.contains(recipe)) {
      favoriteRecipes.remove(recipe);
    } else {
      favoriteRecipes.add(recipe);
    }
  }

  @computed
  ObservableList<Recipe> get filteredRecipes {
    print('Computing filtered recipes with selected cuisine: $selectedCuisine');
    final filtered = ObservableList.of(recipes.where((recipe) {
      // Normalize the search term
      final normalizedSearch = searchTerm.toLowerCase().trim();
      
      // If search term is empty, show all recipes
      if (normalizedSearch.isEmpty) {
        print('Search term is empty, showing all recipes');
      }
      
      // Check if recipe matches search term
      final titleMatch = recipe.title.toLowerCase().contains(normalizedSearch);
      final descriptionMatch = recipe.description.toLowerCase().contains(normalizedSearch);
      final cuisineMatch = recipe.cuisine.toLowerCase().contains(normalizedSearch);
      final ingredientMatch = recipe.ingredients.any((ingredient) =>
          ingredient.toLowerCase().contains(normalizedSearch));
      
      final matchesSearch = titleMatch || descriptionMatch || cuisineMatch || ingredientMatch;
      if (!matchesSearch && normalizedSearch.isNotEmpty) {
        print('Recipe "${recipe.title}" does not match search term "$normalizedSearch"');
      }

      // Cuisine filter
      bool matchesCuisine = selectedCuisine == 'All' ||
          recipe.cuisine.toLowerCase() == selectedCuisine.toLowerCase();
      if (!matchesCuisine) {
        print('Recipe "${recipe.title}" with cuisine "${recipe.cuisine}" does not match selected cuisine "$selectedCuisine"');
      }

      final result = matchesSearch && matchesCuisine;
      if (result) {
        print('Recipe "${recipe.title}" included in filtered results');
      }
      
      return result;
    }).toList());
    
    print('Total filtered recipes: ${filtered.length}');
    return filtered;
  }

  @computed
  ObservableList<Recipe> get favoriteFilteredRecipes {
    return ObservableList.of(favoriteRecipes.where((recipe) {
      // Normalize the search term
      final normalizedSearch = searchTerm.toLowerCase().trim();
      
      // If search term is empty, show all favorite recipes
      if (normalizedSearch.isEmpty) {
        return true;
      }
      
      // Check if recipe matches search term
      final titleMatch = recipe.title.toLowerCase().contains(normalizedSearch);
      final descriptionMatch = recipe.description.toLowerCase().contains(normalizedSearch);
      final cuisineMatch = recipe.cuisine.toLowerCase().contains(normalizedSearch);
      final ingredientMatch = recipe.ingredients.any((ingredient) =>
          ingredient.toLowerCase().contains(normalizedSearch));
      
      final matchesSearch = titleMatch || descriptionMatch || cuisineMatch || ingredientMatch;

      // Cuisine filter
      bool matchesCuisine = selectedCuisine == 'All' ||
          recipe.cuisine.toLowerCase() == selectedCuisine.toLowerCase();

      return matchesSearch && matchesCuisine;
    }).toList());
  }

  @action
  void initializeMockData() {
    // Only initialize if we don't already have recipes
    if (recipes.isNotEmpty) return;
    
    // Add a comprehensive collection of mock recipes with better images
    recipes.addAll([
      Recipe(
        id: 1,
        title: "Classic Margherita Pizza",
        description:
            "A classic Italian pizza with fresh tomatoes, mozzarella, and basil.",
        imageUrl:
            "images/Classic_Margherita_Pizza.jpeg",
        cookingTime: 30,
        ingredients: [
          "1 lb pizza dough",
          "1/2 cup tomato sauce",
          "8 oz fresh mozzarella",
          "Fresh basil leaves",
          "2 tbsp olive oil",
          "Salt to taste"
        ],
        instructions: [
          "Preheat oven to 475°F (245°C).",
          "Roll out pizza dough on a floured surface.",
          "Transfer dough to a pizza stone or baking sheet.",
          "Spread tomato sauce evenly over the dough.",
          "Add torn mozzarella pieces on top.",
          "Drizzle with olive oil and season with salt.",
          "Bake for 12-15 minutes until crust is golden.",
          "Top with fresh basil leaves before serving."
        ],
        cuisine: "Italian",
        difficulty: "Medium",
        nutrition: {
          "Calories": "285",
          "Protein": "12g",
          "Carbs": "36g",
          "Fat": "10g"
        },
        rating: 4.5,
      ),
      Recipe(
        id: 2,
        title: "Chicken Tikka Masala",
        description:
            "Creamy and flavorful Indian curry with tender chicken in a spiced tomato sauce.",
        imageUrl:
            "images/Chicken_Tikka_Masala.jpeg",
        cookingTime: 45,
        ingredients: [
          "1 lb chicken breast, cubed",
          "1 cup plain yogurt",
          "2 tbsp tikka masala paste",
          "1 onion, diced",
          "3 cloves garlic, minced",
          "1 inch ginger, grated",
          "1 can crushed tomatoes",
          "1 cup heavy cream",
          "2 tbsp butter",
          "Cilantro for garnish"
        ],
        instructions: [
          "Marinate chicken in yogurt and half the tikka masala paste for 30 minutes.",
          "Heat butter in a large pan and sauté onions until soft.",
          "Add garlic and ginger, cook for 1 minute.",
          "Add remaining tikka masala paste and cook for 30 seconds.",
          "Add crushed tomatoes and simmer for 10 minutes.",
          "Add marinated chicken and cook until done, about 15 minutes.",
          "Stir in heavy cream and simmer for 5 minutes.",
          "Garnish with cilantro and serve with rice."
        ],
        cuisine: "Indian",
        difficulty: "Hard",
        nutrition: {
          "Calories": "320",
          "Protein": "28g",
          "Carbs": "12g",
          "Fat": "20g"
        },
        rating: 4.7,
      ),
      Recipe(
        id: 3,
        title: "Avocado Toast",
        description:
            "Simple and nutritious breakfast with mashed avocado on toasted bread.",
        imageUrl:
            "images/Avocado_Toast.jpeg",
        cookingTime: 10,
        ingredients: [
          "2 slices whole grain bread",
          "1 ripe avocado",
          "1 tsp lemon juice",
          "Salt and pepper to taste",
          "Red pepper flakes (optional)",
          "Cherry tomatoes, halved (optional)"
        ],
        instructions: [
          "Toast bread until golden brown.",
          "Cut avocado in half and remove pit.",
          "Scoop avocado into a bowl and mash with lemon juice.",
          "Season with salt and pepper.",
          "Spread mashed avocado on toast.",
          "Top with red pepper flakes and cherry tomatoes if desired."
        ],
        cuisine: "American",
        difficulty: "Easy",
        nutrition: {
          "Calories": "250",
          "Protein": "8g",
          "Carbs": "20g",
          "Fat": "15g"
        },
        rating: 4.2,
      ),
      Recipe(
        id: 4,
        title: "Beef Tacos",
        description:
            "Delicious and easy-to-make tacos with seasoned ground beef and fresh toppings.",
        imageUrl:
            "images/Beef_Tacos.jpeg",
        cookingTime: 25,
        ingredients: [
          "1 lb ground beef",
          "1 packet taco seasoning",
          "12 taco shells",
          "1 cup shredded lettuce",
          "1 cup diced tomatoes",
          "1 cup shredded cheese",
          "1/2 cup sour cream",
          "1/4 cup diced onions"
        ],
        instructions: [
          "Brown ground beef in a large skillet over medium-high heat.",
          "Drain excess fat and add taco seasoning with 3/4 cup water.",
          "Simmer for 5 minutes until thickened.",
          "Warm taco shells according to package directions.",
          "Fill each shell with seasoned beef.",
          "Top with lettuce, tomatoes, cheese, sour cream, and onions.",
          "Serve immediately."
        ],
        cuisine: "Mexican",
        difficulty: "Easy",
        nutrition: {
          "Calories": "320",
          "Protein": "20g",
          "Carbs": "25g",
          "Fat": "18g"
        },
        rating: 4.3,
      ),
      Recipe(
        id: 5,
        title: "Vegetable Stir Fry",
        description:
            "Healthy and colorful vegetable stir fry with tofu in a savory sauce.",
        imageUrl:
            "images/Vegetable_Stir_Fry.jpeg",
        cookingTime: 20,
        ingredients: [
          "2 tbsp vegetable oil",
          "1 block firm tofu, cubed",
          "2 bell peppers, sliced",
          "1 cup broccoli florets",
          "1 carrot, julienned",
          "1 cup snap peas",
          "3 tbsp soy sauce",
          "1 tbsp sesame oil",
          "1 tsp ginger, minced",
          "2 cloves garlic, minced"
        ],
        instructions: [
          "Press tofu to remove excess water and cut into cubes.",
          "Heat 1 tbsp oil in a wok or large skillet over high heat.",
          "Add tofu and cook until golden on all sides, about 5 minutes.",
          "Remove tofu and add remaining oil to the pan.",
          "Add vegetables and stir fry for 3-4 minutes until crisp-tender.",
          "Add garlic and ginger, cook for 30 seconds.",
          "Return tofu to pan and add soy sauce and sesame oil.",
          "Toss to combine and cook for 1 minute.",
          "Serve over rice or noodles."
        ],
        cuisine: "Chinese",
        difficulty: "Medium",
        nutrition: {
          "Calories": "280",
          "Protein": "18g",
          "Carbs": "15g",
          "Fat": "19g"
        },
        rating: 4.4,
      ),
      Recipe(
        id: 6,
        title: "Classic Spaghetti Carbonara",
        description:
            "Creamy Italian pasta dish made with eggs, cheese, pancetta, and pepper.",
        imageUrl:
            "images/Classic_Spaghetti_Carbonara.jpeg",
        cookingTime: 25,
        ingredients: [
          "1 lb spaghetti",
          "6 oz pancetta, diced",
          "4 large eggs",
          "1 cup grated Pecorino Romano cheese",
          "1/2 cup grated Parmesan cheese",
          "Black pepper to taste",
          "Salt for pasta water"
        ],
        instructions: [
          "Bring a large pot of salted water to boil for pasta.",
          "Cook pancetta in a large skillet over medium heat until crispy.",
          "Whisk eggs and both cheeses in a bowl until smooth.",
          "Cook pasta until al dente, reserving 1 cup pasta water.",
          "Add 1/2 cup pasta water to the skillet with pancetta.",
          "Drain pasta and add to skillet with pancetta.",
          "Remove from heat and quickly stir in egg mixture.",
          "Add pasta water as needed to create a creamy sauce.",
          "Season with black pepper and serve immediately."
        ],
        cuisine: "Italian",
        difficulty: "Medium",
        nutrition: {
          "Calories": "520",
          "Protein": "25g",
          "Carbs": "65g",
          "Fat": "18g"
        },
        rating: 4.6,
      ),
      Recipe(
        id: 7,
        title: "Chocolate Chip Cookies",
        description:
            "Classic homemade chocolate chip cookies that are crispy on the outside and chewy on the inside.",
        imageUrl:
            "images/Chocolate_Chip_Cookies.jpeg",
        cookingTime: 25,
        ingredients: [
          "2 1/4 cups all-purpose flour",
          "1 tsp baking soda",
          "1 tsp salt",
          "1 cup butter, softened",
          "3/4 cup granulated sugar",
          "3/4 cup brown sugar",
          "2 large eggs",
          "2 tsp vanilla extract",
          "2 cups chocolate chips"
        ],
        instructions: [
          "Preheat oven to 375°F (190°C).",
          "Mix flour, baking soda, and salt in a bowl.",
          "Cream butter and both sugars until fluffy.",
          "Beat in eggs and vanilla extract.",
          "Gradually blend in flour mixture.",
          "Stir in chocolate chips.",
          "Drop rounded tablespoons of dough onto ungreased baking sheets.",
          "Bake for 9-11 minutes until golden brown.",
          "Cool on baking sheets for 2 minutes before transferring to wire racks."
        ],
        cuisine: "American",
        difficulty: "Easy",
        nutrition: {
          "Calories": "120",
          "Protein": "2g",
          "Carbs": "18g",
          "Fat": "6g"
        },
        rating: 4.8,
      ),
      Recipe(
        id: 8,
        title: "Caesar Salad",
        description:
            "Fresh crisp romaine lettuce with homemade Caesar dressing and croutons.",
        imageUrl:
            "images/Caesar_Salad.jpeg",
        cookingTime: 15,
        ingredients: [
          "2 heads romaine lettuce, chopped",
          "1/2 cup grated Parmesan cheese",
          "1 cup croutons",
          "1/3 cup olive oil",
          "2 tbsp lemon juice",
          "2 tsp Worcestershire sauce",
          "1 tsp Dijon mustard",
          "1 clove garlic, minced",
          "Salt and pepper to taste"
        ],
        instructions: [
          "Wash and dry romaine lettuce thoroughly.",
          "Chop lettuce into bite-sized pieces.",
          "Whisk together olive oil, lemon juice, Worcestershire sauce, mustard, and garlic.",
          "Season dressing with salt and pepper.",
          "Toss lettuce with dressing in a large bowl.",
          "Add Parmesan cheese and croutons.",
          "Toss gently to combine.",
          "Serve immediately."
        ],
        cuisine: "Italian",
        difficulty: "Easy",
        nutrition: {
          "Calories": "180",
          "Protein": "6g",
          "Carbs": "12g",
          "Fat": "12g"
        },
        rating: 4.1,
      ),
      Recipe(
        id: 9,
        title: "Vegetable Biryani",
        description:
            "Flavorful Indian rice dish with aromatic spices and mixed vegetables.",
        imageUrl:
            "images/Vegetable_Biryani.jpeg",
        cookingTime: 50,
        ingredients: [
          "2 cups basmati rice",
          "2 tbsp ghee or butter",
          "1 large onion, sliced",
          "1 cup mixed vegetables (carrots, peas, beans)",
          "1 tsp ginger-garlic paste",
          "1 tsp cumin seeds",
          "2 bay leaves",
          "1/2 tsp turmeric",
          "1 tsp red chili powder",
          "1/2 cup yogurt",
          "2 tbsp chopped cilantro",
          "Salt to taste"
        ],
        instructions: [
          "Soak rice for 30 minutes and drain.",
          "Heat ghee in a large pot and fry onions until golden.",
          "Add ginger-garlic paste and cook for 1 minute.",
          "Add cumin seeds, bay leaves, turmeric, and chili powder.",
          "Add vegetables and cook for 5 minutes.",
          "Add yogurt and cook for 2 minutes.",
          "Add rice and 4 cups water, season with salt.",
          "Bring to a boil, then reduce heat and cover.",
          "Simmer for 15-20 minutes until rice is cooked.",
          "Garnish with cilantro and serve hot."
        ],
        cuisine: "Indian",
        difficulty: "Hard",
        nutrition: {
          "Calories": "320",
          "Protein": "8g",
          "Carbs": "60g",
          "Fat": "6g"
        },
        rating: 4.5,
      ),
      Recipe(
        id: 10,
        title: "Grilled Salmon",
        description:
            "Perfectly grilled salmon fillet with lemon herb seasoning.",
        imageUrl:
            "images/Grilled_Salmon.jpeg",
        cookingTime: 20,
        ingredients: [
          "4 salmon fillets",
          "2 tbsp olive oil",
          "1 lemon, sliced",
          "2 tbsp fresh dill, chopped",
          "2 cloves garlic, minced",
          "Salt and pepper to taste",
          "1 tsp paprika"
        ],
        instructions: [
          "Preheat grill to medium-high heat.",
          "Pat salmon dry and brush with olive oil.",
          "Season with salt, pepper, and paprika.",
          "Place lemon slices on grill for 1 minute.",
          "Place salmon on grill, skin-side up.",
          "Grill for 4-5 minutes until well-marked.",
          "Flip carefully and add lemon slices on top.",
          "Grill for another 3-4 minutes until fish flakes easily.",
          "Garnish with fresh dill and serve."
        ],
        cuisine: "American",
        difficulty: "Medium",
        nutrition: {
          "Calories": "280",
          "Protein": "34g",
          "Carbs": "2g",
          "Fat": "15g"
        },
        rating: 4.6,
      ),
      
      // North Indian Recipes
      Recipe(
        id: 11,
        title: "Butter Chicken",
        description:
            "Creamy and rich North Indian curry with tender chicken in a tomato-based sauce.",
        imageUrl:
            "images/Butter_Chicken.jpeg",
        cookingTime: 50,
        ingredients: [
          "1 lb chicken breast, cubed",
          "1 cup tomato puree",
          "1/2 cup heavy cream",
          "2 tbsp butter",
          "1 onion, finely chopped",
          "3 cloves garlic, minced",
          "1 inch ginger, grated",
          "1 tsp garam masala",
          "1/2 tsp turmeric",
          "1 tsp red chili powder",
          "Salt to taste",
          "Fresh cilantro for garnish"
        ],
        instructions: [
          "Marinate chicken with yogurt, ginger-garlic paste, and salt for 30 minutes.",
          "Heat butter in a pan and sauté onions until golden brown.",
          "Add ginger-garlic paste and cook for a minute.",
          "Add tomato puree and cook until oil separates.",
          "Add spices and cook for 2 minutes.",
          "Add marinated chicken and cook until done.",
          "Stir in cream and simmer for 5 minutes.",
          "Garnish with cilantro and serve with naan or rice."
        ],
        cuisine: "Indian",
        difficulty: "Medium",
        nutrition: {
          "Calories": "380",
          "Protein": "32g",
          "Carbs": "12g",
          "Fat": "24g"
        },
        rating: 4.8,
      ),
      Recipe(
        id: 12,
        title: "Dal Makhani",
        description:
            "Rich and creamy black lentil curry slow-cooked with butter and cream.",
        imageUrl:
            "images/Dal_Makhani.jpeg",
        cookingTime: 60,
        ingredients: [
          "1 cup whole black lentils (urad dal)",
          "1/4 cup red kidney beans (rajma)",
          "3 tbsp butter",
          "1 onion, finely chopped",
          "3 cloves garlic, minced",
          "1 inch ginger, grated",
          "1 tsp cumin seeds",
          "1/2 tsp turmeric",
          "1 tsp red chili powder",
          "1 tsp garam masala",
          "1/2 cup heavy cream",
          "Salt to taste",
          "Fresh cilantro for garnish"
        ],
        instructions: [
          "Soak lentils and kidney beans overnight.",
          "Pressure cook with water until soft and creamy (45 minutes).",
          "Heat butter in a pan and sauté cumin seeds.",
          "Add onions, ginger, and garlic. Cook until golden.",
          "Add spices and cook for 2 minutes.",
          "Add cooked lentils and mash slightly.",
          "Simmer for 20 minutes on low heat.",
          "Stir in cream and cook for 5 minutes.",
          "Garnish with cilantro and serve with rice or roti."
        ],
        cuisine: "Indian",
        difficulty: "Hard",
        nutrition: {
          "Calories": "320",
          "Protein": "18g",
          "Carbs": "42g",
          "Fat": "12g"
        },
        rating: 4.7,
      ),
      Recipe(
        id: 13,
        title: "Paneer Tikka",
        description:
            "Grilled cottage cheese cubes marinated in yogurt and spices, served with onions and peppers.",
        imageUrl:
            "images/Paneer_Tikka.jpeg",
        cookingTime: 35,
        ingredients: [
          "1 lb paneer (cottage cheese), cubed",
          "1 cup yogurt",
          "1 tbsp ginger-garlic paste",
          "1 tsp turmeric",
          "1 tsp red chili powder",
          "1 tsp garam masala",
          "1 tsp cumin powder",
          "1 bell pepper, cubed",
          "1 onion, cubed",
          "1 tsp kasuri methi (dried fenugreek leaves)",
          "Salt to taste",
          "Lemon juice for garnish"
        ],
        instructions: [
          "Cut paneer into cubes and soak in warm water for 10 minutes.",
          "Mix yogurt with all spices and ginger-garlic paste to make marinade.",
          "Add paneer, onions, and peppers to marinade. Refrigerate for 1 hour.",
          "Skewer the marinated ingredients alternately.",
          "Grill or bake at 400°F for 15-20 minutes, turning once.",
          "Sprinkle kasuri methi and lemon juice before serving.",
          "Serve hot with mint chutney and onion rings."
        ],
        cuisine: "Indian",
        difficulty: "Medium",
        nutrition: {
          "Calories": "280",
          "Protein": "22g",
          "Carbs": "10g",
          "Fat": "18g"
        },
        rating: 4.6,
      ),
      
      // South Indian Recipes
      Recipe(
        id: 14,
        title: "Dosa",
        description:
            "Crispy South Indian crepe made from fermented rice and lentil batter, served with chutney and sambar.",
        imageUrl:
            "images/Dosa.jpeg",
        cookingTime: 40,
        ingredients: [
          "2 cups rice",
          "1/2 cup urad dal (black gram)",
          "1/4 tsp fenugreek seeds",
          "Salt to taste",
          "Oil for cooking",
          "Potato masala for filling",
          "Coconut chutney",
          "Sambar"
        ],
        instructions: [
          "Soak rice, urad dal, and fenugreek seeds separately for 4-6 hours.",
          "Grind dal first to a fluffy consistency, then grind rice.",
          "Mix both batters and ferment overnight.",
          "Mix well and adjust consistency with water.",
          "Heat dosa pan and spread a ladle of batter in circular motion.",
          "Drizzle oil and cook until crispy and golden.",
          "Serve hot with potato masala, chutney, and sambar."
        ],
        cuisine: "Indian",
        difficulty: "Hard",
        nutrition: {
          "Calories": "180",
          "Protein": "5g",
          "Carbs": "32g",
          "Fat": "3g"
        },
        rating: 4.5,
      ),
      Recipe(
        id: 15,
        title: "Sambar",
        description:
            "Spicy and tangy lentil-based vegetable stew from South India, served with rice or dosa.",
        imageUrl:
            "images/Sambar.jpeg",
        cookingTime: 45,
        ingredients: [
          "1 cup toor dal (pigeon peas)",
          "2 tbsp sambar powder",
          "1 tsp turmeric",
          "1 tbsp tamarind paste",
          "Mixed vegetables (drumsticks, carrots, beans, pumpkin)",
          "1 onion, chopped",
          "2 tbsp coconut, grated",
          "2 tbsp coriander seeds",
          "2 tbsp chana dal",
          "2 red chilies",
          "1 tsp mustard seeds",
          "Curry leaves",
          "Salt to taste"
        ],
        instructions: [
          "Pressure cook toor dal with turmeric until soft.",
          "Roast coconut, coriander seeds, chana dal, and red chilies. Grind to paste.",
          "Cook mixed vegetables with water until tender.",
          "Add cooked dal, tamarind paste, and sambar powder to vegetables.",
          "Add ground coconut paste and simmer for 10 minutes.",
          "For tempering, heat oil and add mustard seeds, curry leaves, and onions.",
          "Pour tempering over sambar and serve hot with rice or dosa."
        ],
        cuisine: "Indian",
        difficulty: "Medium",
        nutrition: {
          "Calories": "180",
          "Protein": "8g",
          "Carbs": "28g",
          "Fat": "4g"
        },
        rating: 4.4,
      ),
      Recipe(
        id: 16,
        title: "Idli",
        description:
            "Soft and fluffy steamed rice cakes made from fermented batter, a healthy South Indian breakfast.",
        imageUrl:
            "images/Idli.jpeg",
        cookingTime: 35,
        ingredients: [
          "2 cups rice",
          "1/2 cup urad dal (black gram)",
          "1/4 tsp fenugreek seeds",
          "Salt to taste",
          "Oil for greasing"
        ],
        instructions: [
          "Soak rice, urad dal, and fenugreek seeds separately for 4-6 hours.",
          "Grind dal first to a fluffy consistency, then grind rice.",
          "Mix both batters and ferment overnight for 8-10 hours.",
          "Grease idli molds with oil.",
          "Fill molds 3/4 full with batter.",
          "Steam in idli cooker for 10-12 minutes.",
          "Serve hot with coconut chutney and sambar."
        ],
        cuisine: "Indian",
        difficulty: "Hard",
        nutrition: {
          "Calories": "120",
          "Protein": "4g",
          "Carbs": "24g",
          "Fat": "1g"
        },
        rating: 4.3,
      ),
      
      // Other Regional Indian Recipes
      Recipe(
        id: 17,
        title: "Biryani",
        description:
            "Fragrant rice dish layered with spiced meat or vegetables, a royal delicacy from Hyderabad.",
        imageUrl:
            "images/Biryani.jpeg",
        cookingTime: 55,
        ingredients: [
          "2 cups basmati rice",
          "1 lb chicken or mutton, cut in pieces",
          "2 large onions, sliced",
          "1/2 cup yogurt",
          "2 tbsp ginger-garlic paste",
          "1/2 cup mint leaves, chopped",
          "1/2 cup coriander leaves, chopped",
          "1/2 tsp saffron soaked in milk",
          "2 bay leaves",
          "4 green chilies, slit",
          "1/2 cup ghee or butter",
          "Biryani spices (cinnamon, cardamom, cloves)",
          "Salt to taste"
        ],
        instructions: [
          "Soak rice for 30 minutes and cook until 80% done. Drain and set aside.",
          "Marinate meat with yogurt, ginger-garlic paste, and half the spices for 1 hour.",
          "Fry onions until golden brown. Half for layering, half for meat.",
          "Cook marinated meat with onions and spices until tender.",
          "Layer cooked rice and meat in a heavy-bottomed pan.",
          "Sprinkle fried onions, mint, coriander, and saffron milk.",
          "Seal pan with dough and cook on low heat for 20 minutes (dum cooking).",
          "Mix gently and serve hot with raita."
        ],
        cuisine: "Indian",
        difficulty: "Hard",
        nutrition: {
          "Calories": "420",
          "Protein": "22g",
          "Carbs": "52g",
          "Fat": "16g"
        },
        rating: 4.9,
      ),
      Recipe(
        id: 18,
        title: "Pav Bhaji",
        description:
            "Spicy mashed vegetable curry served with buttered bread rolls, a popular street food from Mumbai.",
        imageUrl:
            "images/Pav_Bhaji.jpeg",
        cookingTime: 40,
        ingredients: [
          "3 potatoes, boiled and mashed",
          "1 cup mixed vegetables (cauliflower, peas, carrots, beans)",
          "2 onions, chopped",
          "2 tomatoes, chopped",
          "1/2 cup pav bhaji masala",
          "1 tsp turmeric",
          "1 tsp red chili powder",
          "2 tbsp butter",
          "1 lemon, cut in wedges",
          "Coriander leaves for garnish",
          "8 pav buns",
          "Butter for pav"
        ],
        instructions: [
          "Pressure cook mixed vegetables with turmeric and salt until soft.",
          "Mash vegetables and set aside.",
          "Heat butter in a pan and sauté onions until golden.",
          "Add tomatoes and cook until mushy.",
          "Add pav bhaji masala and cook for 2 minutes.",
          "Add mashed vegetables and mix well.",
          "Cook for 10 minutes, mashing further with a potato masher.",
          "Toast pav buns with butter and serve with bhaji, lemon, and onions."
        ],
        cuisine: "Indian",
        difficulty: "Medium",
        nutrition: {
          "Calories": "320",
          "Protein": "8g",
          "Carbs": "48g",
          "Fat": "12g"
        },
        rating: 4.5,
      ),
      
      // Bengali Recipes
      Recipe(
        id: 19,
        title: "Fish Curry",
        description:
            "Traditional Bengali fish curry with mustard sauce, a staple dish from West Bengal.",
        imageUrl:
            "images/Fish_Curry.jpeg",
        cookingTime: 35,
        ingredients: [
          "1 lb fish (rohu or katla), cut in pieces",
          "2 tbsp mustard paste",
          "1 onion, sliced",
          "2 green chilies, slit",
          "1 tsp turmeric",
          "1/2 tsp red chili powder",
          "1/2 tsp cumin powder",
          "2 tbsp mustard oil",
          "Salt to taste",
          "Fresh coriander for garnish"
        ],
        instructions: [
          "Marinate fish with turmeric and salt for 15 minutes.",
          "Heat mustard oil in a pan and fry fish until golden. Remove and set aside.",
          "In the same oil, add onions and cook until brown.",
          "Add green chilies and cook for 2 minutes.",
          "Add all dry spices and cook for a minute.",
          "Add mustard paste and cook for 3 minutes.",
          "Add 1 cup warm water and bring to a boil.",
          "Add fried fish and simmer for 10 minutes.",
          "Garnish with coriander and serve with rice."
        ],
        cuisine: "Indian",
        difficulty: "Medium",
        nutrition: {
          "Calories": "240",
          "Protein": "26g",
          "Carbs": "8g",
          "Fat": "12g"
        },
        rating: 4.6,
      ),
      
      // Gujarati Recipes
      Recipe(
        id: 20,
        title: "Dhokla",
        description:
            "Savory steamed snack made from fermented chickpea flour, a popular dish from Gujarat.",
        imageUrl:
            "images/Dhokla.jpeg",
        cookingTime: 45,
        ingredients: [
          "2 cups besan (chickpea flour)",
          "1/2 cup yogurt",
          "1 tsp ginger-green chili paste",
          "1 tsp turmeric",
          "1 tsp salt",
          "1/2 tsp citric acid or lemon juice",
          "1/4 cup oil for tempering",
          "1 tsp mustard seeds",
          "1 tsp sesame seeds",
          "2-3 green chilies, chopped",
          "Curry leaves",
          "Fresh coriander for garnish"
        ],
        instructions: [
          "Mix besan with yogurt, ginger-chili paste, turmeric, and salt to make a thick batter.",
          "Add citric acid or lemon juice and mix well. Let it ferment for 15 minutes.",
          "Pour batter in a greased dish and steam for 20 minutes.",
          "For tempering, heat oil and add mustard seeds. When they splutter, add sesame seeds.",
          "Add green chilies and curry leaves. Cook for 30 seconds.",
          "Pour tempering over steamed dhokla.",
          "Cut into diamonds and garnish with coriander.",
          "Serve with green chutney and tamarind chutney."
        ],
        cuisine: "Indian",
        difficulty: "Medium",
        nutrition: {
          "Calories": "180",
          "Protein": "8g",
          "Carbs": "22g",
          "Fat": "6g"
        },
        rating: 4.4,
      ),
      
      // Rajasthani Recipes
      Recipe(
        id: 21,
        title: "Dal Baati Churma",
        description:
            "Classic Rajasthani dish with hard wheat rolls, lentil curry, and sweet crumbled wheat.",
        imageUrl:
            "images/Dal_Baati_Churma.jpeg",
        cookingTime: 70,
        ingredients: [
          "1 cup wheat flour",
          "1/2 cup ghee",
          "1 cup mixed lentils (toor, moong, chana)",
          "2 tbsp ghee for dal",
          "1 tsp cumin seeds",
          "1 tsp ginger-garlic paste",
          "1 tsp red chili powder",
          "1/2 tsp turmeric",
          "1/2 cup ghee for churma",
          "1/2 cup sugar",
          "1/4 cup chopped nuts"
        ],
        instructions: [
          "For baati: Mix wheat flour with ghee and salt. Knead into stiff dough.",
          "Shape into small balls and bake at 350°F for 30 minutes until golden.",
          "For dal: Pressure cook lentils with turmeric until soft.",
          "Heat ghee and add cumin seeds. Add ginger-garlic paste and cook.",
          "Add spices and cooked dal. Simmer for 10 minutes.",
          "For churma: Crumble baked baati and mix with ghee and sugar.",
          "Add chopped nuts and mix well.",
          "Serve hot baati with dal and churma."
        ],
        cuisine: "Indian",
        difficulty: "Hard",
        nutrition: {
          "Calories": "480",
          "Protein": "16g",
          "Carbs": "52g",
          "Fat": "24g"
        },
        rating: 4.7,
      ),
      
      // Punjabi Recipes
      Recipe(
        id: 22,
        title: "Chole Bhature",
        description:
            "Spicy chickpea curry served with deep-fried bread, a popular North Indian dish.",
        imageUrl:
            "images/Chole_Bhature.jpeg",
        cookingTime: 60,
        ingredients: [
          "2 cups chickpeas, soaked overnight",
          "2 onions, chopped",
          "2 tomatoes, chopped",
          "1/2 cup ginger-garlic paste",
          "2 tbsp chole masala",
          "1 tsp turmeric",
          "1 tsp red chili powder",
          "1/2 cup oil for cooking",
          "For bhature: 2 cups flour, 1/4 cup yogurt, 2 tbsp oil",
          "Salt to taste"
        ],
        instructions: [
          "Pressure cook chickpeas with turmeric and salt until soft.",
          "Heat oil in a pan and add onions. Cook until golden brown.",
          "Add ginger-garlic paste and cook for 2 minutes.",
          "Add tomatoes and cook until mushy.",
          "Add chole masala and all dry spices. Cook for 3 minutes.",
          "Add cooked chickpeas and 1 cup water. Simmer for 20 minutes.",
          "For bhature: Mix flour, yogurt, oil, and salt to make soft dough.",
          "Roll into circles and deep fry until golden brown.",
          "Serve hot chole with bhature and onions."
        ],
        cuisine: "Indian",
        difficulty: "Medium",
        nutrition: {
          "Calories": "520",
          "Protein": "18g",
          "Carbs": "68g",
          "Fat": "22g"
        },
        rating: 4.8,
      ),
      
      // Kashmiri Recipes
      Recipe(
        id: 23,
        title: "Rogan Josh",
        description:
            "Aromatic lamb curry with deep red color, a signature dish from Kashmir.",
        imageUrl:
            "images/Rogan_Josh.jpeg",
        cookingTime: 65,
        ingredients: [
          "1 lb lamb, cut in pieces",
          "2 large onions, sliced",
          "1/2 cup yogurt",
          "2 tbsp ginger-garlic paste",
          "2 tbsp Rogan Josh masala",
          "1 tsp turmeric",
          "2 bay leaves",
          "3-4 green cardamom pods",
          "2-3 cloves",
          "1-inch cinnamon stick",
          "2 tbsp ghee",
          "Salt to taste",
          "Fresh cilantro for garnish"
        ],
        instructions: [
          "Marinate lamb with yogurt, ginger-garlic paste, and half the spices for 1 hour.",
          "Heat ghee in a pan and fry onions until golden brown.",
          "Add marinated lamb and cook on high heat for 10 minutes.",
          "Add remaining spices and 1 cup warm water.",
          "Cover and simmer for 45 minutes until lamb is tender.",
          "Remove bay leaves and adjust consistency.",
          "Garnish with fresh cilantro and serve with rice or naan."
        ],
        cuisine: "Indian",
        difficulty: "Hard",
        nutrition: {
          "Calories": "380",
          "Protein": "34g",
          "Carbs": "12g",
          "Fat": "24g"
        },
        rating: 4.7,
      ),
      
      // Maharashtrian Recipes
      Recipe(
        id: 24,
        title: "Puran Poli",
        description:
            "Sweet flatbread stuffed with lentil and jaggery filling, a festive dish from Maharashtra.",
        imageUrl:
            "images/Puran_Poli.jpeg",
        cookingTime: 50,
        ingredients: [
          "1 cup chana dal (Bengal gram)",
          "1 cup jaggery, grated",
          "1/2 tsp cardamom powder",
          "2 cups whole wheat flour",
          "1/4 cup ghee",
          "1/2 tsp turmeric",
          "Oil for cooking",
          "Milk for dough"
        ],
        instructions: [
          "Boil chana dal until soft and mash well.",
          "Add grated jaggery and cardamom powder. Cook until it forms a thick paste.",
          "Cool the filling completely.",
          "For dough: Mix wheat flour, turmeric, and ghee. Knead with milk into soft dough.",
          "Divide dough and filling into equal portions.",
          "Roll a portion of dough, place filling in center, and seal edges.",
          "Roll gently into a circle, ensuring filling is evenly distributed.",
          "Heat tawa and cook puran poli on both sides with ghee until golden.",
          "Serve hot with ghee or milk."
        ],
        cuisine: "Indian",
        difficulty: "Medium",
        nutrition: {
          "Calories": "280",
          "Protein": "10g",
          "Carbs": "48g",
          "Fat": "8g"
        },
        rating: 4.5,
      ),
    ]);
  }
}