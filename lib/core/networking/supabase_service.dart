import 'dart:developer';

import 'package:elcenter/core/constants/api_constants.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Supabase is used for data only. Identity comes from Firebase: its ID token
/// is sent as the JWT on every request, so RLS sees the Firebase uid as `sub`.
/// Note: with [Supabase.initialize]'s `accessToken`, `supabase.auth` is disabled.
class SupabaseService {
  static Future<void> initSupbase() async {
    try {
      await Supabase.initialize(
        url: ApiConstants.supabaseProjectUrl,
        publishableKey: ApiConstants.supabasePublishableKey,
        // accessToken: _firebaseIdToken,
      );
      log('=======================Supabase initialized=============================');
    } catch (e) {
      log('Error: ================= $e =====================');
    }
  }

  // static Future<String?> _firebaseIdToken() async =>
  //     await FirebaseAuth.instance.currentUser?.getIdToken();
}
