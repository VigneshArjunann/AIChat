import 'package:chat/features/auth/presentation/providers/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/sign_in_with_google.dart';
import '../../domain/usecases/sign_out.dart';


final authControllerProvider =
    StateNotifierProvider<AuthController, AsyncValue<UserEntity?>>((ref) {
  final signInUseCase = ref.read(signInWithGoogleProvider);
  final signOutUseCase = ref.read(signOutProvider);
  return AuthController(signInUseCase, signOutUseCase);
});

class AuthController extends StateNotifier<AsyncValue<UserEntity?>> {
  final SignInWithGoogle signInWithGoogle;
  final SignOut signOut;

  AuthController(this.signInWithGoogle, this.signOut)
      : super(const AsyncData(null));

  Future<void> login() async {
    state = const AsyncLoading();
    try {
      final user = await signInWithGoogle();
      state = AsyncData(user);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> logout() async {
    state = const AsyncLoading();
    try {
      await signOut();
      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}