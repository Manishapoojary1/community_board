import '../models/comment_model.dart';

class CommentService {
  final List<Comment> _comments = [];

  Stream<List<Comment>> getComments(String postId) async* {
    yield _comments.where((c) => c.postId == postId).toList();
  }

  Future<void> addComment(Comment comment) async {
    _comments.add(comment);
  }

  Future<void> deleteComment(String id) async {
    _comments.removeWhere((c) => c.id == id);
  }
}
