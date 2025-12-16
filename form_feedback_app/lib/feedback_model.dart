// feedback_model.dart

class FeedbackModel {
  String name;
  String comment;
  int rating;

  FeedbackModel({
    required this.name,
    required this.comment,
    required this.rating,
  });

  @override
  String toString() {
    return 'Nama: $name\nKomentar: $comment\nRating: $rating/5';
  }
}