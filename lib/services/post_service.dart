import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/post_model.dart';

class PostService {
  final CollectionReference _postRef = FirebaseFirestore.instance.collection(
    'posts',
  );

  Future<void> addPost(Post post) async {
    await _postRef.add(post.toMap());
  }

  Future<void> updatePost(Post post) async {
    await _postRef.doc(post.id).update(post.toMap());
  }

  Future<void> deletePost(String id) async {
    await _postRef.doc(id).delete();
  }

  Stream<List<Post>> getPosts() {
    return _postRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Post.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }
}
