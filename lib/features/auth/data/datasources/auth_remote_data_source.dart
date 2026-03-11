import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/user_entity.dart';

class AuthRemoteDataSource {
  final FirebaseFirestore _firestore;

  AuthRemoteDataSource(this._firestore);



  Future<void> saveUser(UserEntity user) async {
    final userDoc = _firestore.collection('users').doc(user.id);
    await userDoc.set({
      'uid': user.id,
      'name': user.name,
      'email': user.email,
      'lastLogin': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}