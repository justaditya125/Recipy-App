import 'package:json_annotation/json_annotation.dart';

part 'recipe.g.dart';

@JsonSerializable()
class Recipe {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  final int cookingTime; // in minutes
  final List<String> ingredients;
  final List<String> instructions;
  final String cuisine;
  final String difficulty; // easy, medium, hard
  final Map<String, String> nutrition; // key-value pairs for nutrition info
  final double rating;

  Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.cookingTime,
    required this.ingredients,
    required this.instructions,
    required this.cuisine,
    required this.difficulty,
    required this.nutrition,
    required this.rating,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) => _$RecipeFromJson(json);

  Map<String, dynamic> toJson() => _$RecipeToJson(this);
  
  String getDynamicImageUrl() {

    final encodedTitle = Uri.encodeComponent(title);
    return 'https://source.unsplash.com/800x600/?food,$encodedTitle';
  }
}