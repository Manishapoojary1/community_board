class Comment {
  final String id;
  final String postId;
  final String author;
  final String message;

  Comment({
    required this.id,
    required this.postId,
    required this.author,
    required this.message,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: json['id'],
      postId: json['postId'],
      author: json['author'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'postId': postId,
        'author': author,
        'message': message,
      };
}
