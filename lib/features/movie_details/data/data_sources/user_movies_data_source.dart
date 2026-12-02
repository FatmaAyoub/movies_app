import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserMoviesDataSource {
  UserMoviesDataSource(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _list(String name) {
    final uid = _auth.currentUser?.uid;
    if (uid == null) throw Exception('Please login first');
    return _firestore.collection('users').doc(uid).collection(name);
  }

  Future<void> addToHistory(int movieId) {
    return _list('history').doc('$movieId').set({
      'movieId': movieId,
      'addedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<List<int>> getHistoryIds() async {
    final snapshot =
    await _list('history').orderBy('addedAt', descending: true).get();
    return snapshot.docs.map((d) => d['movieId'] as int).toList();
  }
  Future<bool> isInWatchlist(int movieId) async {
    final doc = await _list('watchlist').doc('$movieId').get();
    return doc.exists;
  }

  Future<void> addToWatchlist(int movieId) {
    return _list('watchlist').doc('$movieId').set({
      'movieId': movieId,
      'addedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> removeFromWatchlist(int movieId) {
    return _list('watchlist').doc('$movieId').delete();
  }

  Future<List<int>> getWatchlistIds() async {
    final snapshot =
    await _list('watchlist').orderBy('addedAt', descending: true).get();
    return snapshot.docs.map((d) => d['movieId'] as int).toList();
  }
}