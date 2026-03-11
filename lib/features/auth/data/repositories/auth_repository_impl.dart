import 'package:chat/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {

  final FirebaseAuth firebaseAuth;
  final GoogleSignIn googleSignIn;
  
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({
    required this.firebaseAuth,
    required this.googleSignIn,
    required this.remoteDataSource
  });
  

  @override
  Future<UserEntity?> signInWithGoogle() async {

    final account = await googleSignIn.signIn();
    if (account == null) return null;

    final auth = await account.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: auth.accessToken,
      idToken: auth.idToken,
    );

    final userCredential =
        await firebaseAuth.signInWithCredential(credential);

    final user = userCredential.user;

    return UserEntity(
      id: user!.uid,
      name: user.displayName ?? "",
      email: user.email ?? "",
    );
  }

  @override
  Future<void> signOut() async {
    await googleSignIn.signOut();
    await firebaseAuth.signOut();
  }

   @override
  Future<void> saveUser(UserEntity user) async {
    await remoteDataSource.saveUser(user);
  }
}