import 'dart:convert';
import 'package:http/http.dart' as http;

class ImageService {
  
  static const String _unsplashAccessKey = 'YOUR_UNSPLASH_ACCESS_KEY';
  static const String _unsplashBaseUrl = 'https://api.unsplash.com';
  
  static const String _pexelsApiKey = 'YOUR_PEXELS_API_KEY';
  static const String _pexelsBaseUrl = 'https://api.pexels.com';
  
  static Future<List<String>> fetchFoodImagesFromUnsplash(String searchTerm) async {
    try {
      final response = await http.get(
        Uri.parse('$_unsplashBaseUrl/search/photos?query=$searchTerm&per_page=10'),
        headers: {
          'Authorization': 'Client-ID $_unsplashAccessKey',
        },
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<String> imageUrls = [];
        
        for (var result in data['results']) {
          imageUrls.add(result['urls']['regular']);
        }
        
        return imageUrls;
      } else {
        print('Failed to fetch images from Unsplash: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Error fetching images from Unsplash: $e');
      return [];
    }
  }
  
  static Future<List<String>> fetchFoodImagesFromPexels(String searchTerm) async {
    try {
      final response = await http.get(
        Uri.parse('$_pexelsBaseUrl/v1/search?query=$searchTerm&per_page=10'),
        headers: {
          'Authorization': '$_pexelsApiKey',
        },
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<String> imageUrls = [];
        
        for (var photo in data['photos']) {
          imageUrls.add(photo['src']['medium']);
        }
        
        return imageUrls;
      } else {
        print('Failed to fetch images from Pexels: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Error fetching images from Pexels: $e');
      return [];
    }
  }
  
  static Future<String> getFoodImageUrl(String recipeTitle) async {

    final encodedTitle = Uri.encodeComponent(recipeTitle);
    return 'https://source.unsplash.com/800x600/?food,$encodedTitle';
  }
}