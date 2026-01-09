import 'restaurant_type.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  double averageRating;
  List<RestaurantComment> comments;

  Restaurant({
    required this.name,
    required this.address,
    required this.type,
    this.averageRating = 0.0,
    this.comments = const [],
  });

  void addComment(String author, String text, int rating) {
    comments.add(
      RestaurantComment(
        author: author,
        text: text,
        rating: rating,
        date: DateTime.now(),
      ),
    );
    _updateAverageRating();
  }

  void _updateAverageRating() {
    if (comments.isEmpty) {
      averageRating = 0.0;
      return;
    }

    double total = 0;
    for (var comment in comments) {
      total += comment.rating;
    }
    averageRating = total / comments.length;
  }
}

class RestaurantComment {
  final String author;
  final String text;
  final int rating; // 1-5 stars
  final DateTime date;

  RestaurantComment({
    required this.author,
    required this.text,
    required this.rating,
    required this.date,
  });
}
