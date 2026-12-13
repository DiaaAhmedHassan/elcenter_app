import 'dart:developer';

import 'package:elcenter/core/constants/api_constants.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {

  final supabase = Supabase.instance.client;
  
  static Future<void> initSupbase() async{

    try{
       await Supabase.initialize(
      url: ApiConstants.supabaseProjectUrl,
      publishableKey: ApiConstants.supabasePublishableKey
      );

     
      log("=======================Supabase initialized=============================");
    }catch(e){
      log("Error: ================= $e =====================");
    }



   
  }
}