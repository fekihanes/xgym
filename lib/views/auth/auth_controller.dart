import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthController extends GetxController {
  final SupabaseClient supabase = Supabase.instance.client;

  Rxn<User> currentUser = Rxn<User>();

  @override
  void onInit() {
    super.onInit();
    currentUser.value = supabase.auth.currentUser;

    supabase.auth.onAuthStateChange.listen((data) {
      currentUser.value = data.session?.user;
    });
  }

  Future<void> signUp(String email, String password) async {
    final res = await supabase.auth.signUp(email: email, password: password);
    currentUser.value = res.user;
  }

  Future<void> signIn(String email, String password) async {
    final res =
        await supabase.auth.signInWithPassword(email: email, password: password);
    currentUser.value = res.user;
  }

  Future<void> signOut() async {
    await supabase.auth.signOut();
    currentUser.value = null;
  }

  Future<void> resetPassword(String email) async {
    await supabase.auth.resetPasswordForEmail(email);
  }

  Future<void> signInWithProvider(OAuthProvider provider) async {
    await supabase.auth.signInWithOAuth(
      provider,
      redirectTo: 'io.supabase.xgym://login-callback',
    );
  }
}
