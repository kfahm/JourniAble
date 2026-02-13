import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final _db = FirebaseFirestore.instance;

  /// Create user profile (on signup)
  Future<void> createUserProfile({
    required String uid,
    required String email,
    required String role,
  }) async {
    await _db.collection('users').doc(uid).set({
      'email': email,
      'role': role,
      'name': '',
      'createdAt': FieldValue.serverTimestamp(),

      // Student data
      'preferences': {
        'theme': 'default',
        'audio': true,
      },

      'inventory': {
        'coins': 0,
        'items': [],
      },
    });
  }

  /// Get user profile
  Future<Map<String, dynamic>?> getUserProfile(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    return doc.data();
  }

  /// Update name
  Future<void> updateName(String uid, String name) async {
    await _db.collection('users').doc(uid).update({
      'name': name,
    });
  }

  /// Add coins (example)
  Future<void> addCoins(String uid, int amount) async {
    await _db.collection('users').doc(uid).update({
      'inventory.coins': FieldValue.increment(amount),
    });
  }
}
