import 'package:chat/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:chat/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:chat/features/auth/domain/repositories/auth_repository.dart';
import 'package:chat/features/auth/domain/usecases/sign_in_with_google.dart';
import 'package:chat/features/auth/domain/usecases/sign_out.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSource(FirebaseFirestore.instance);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
    final remoteSource = ref.read(authRemoteDataSourceProvider);

  return AuthRepositoryImpl(
    firebaseAuth: FirebaseAuth.instance,
    googleSignIn: GoogleSignIn(), remoteDataSource: remoteSource,
  );
});

final signInWithGoogleProvider = Provider((ref) {
  final repo = ref.read(authRepositoryProvider);
  return SignInWithGoogle(repo);
});

final signOutProvider = Provider<SignOut>((ref) {
  final repo = ref.read(authRepositoryProvider);
  return SignOut(repo);
});