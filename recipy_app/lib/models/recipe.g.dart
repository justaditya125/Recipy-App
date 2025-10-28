// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Recipe _$RecipeFromJson(Map<String, dynamic> json) => Recipe(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  description: json['description'] as String,
  imageUrl: json['imageUrl'] as String,
  cookingTime: (json['cookingTime'] as num).toInt(),
  ingredients: (json['ingredients'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  instructions: (json['instructions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  cuisine: json['cuisine'] as String,
  difficulty: json['difficulty'] as String,
  nutrition: Map<String, String>.from(json['nutrition'] as Map),
  rating: (json['rating'] as num).toDouble(),
);

Map<String, dynamic> _$RecipeToJson(Recipe instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'imageUrl': instance.imageUrl,
  'cookingTime': instance.cookingTime,
  'ingredients': instance.ingredients,
  'instructions': instance.instructions,
  'cuisine': instance.cuisine,
  'difficulty': instance.difficulty,
  'nutrition': instance.nutrition,
  'rating': instance.rating,
};
