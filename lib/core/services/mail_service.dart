import 'dart:developer';

import 'package:open_mail/open_mail.dart';

class MailService {
  static Future<bool> openGmail() async {
    log("Open email");
  try {
    final apps = await OpenMail.getMailApps();

    MailApp? gmail;

    for (final app in apps) {
      if (app.name.toLowerCase() == 'gmail') {
        gmail = app;
        break;
      }
    }

    if (gmail == null) {
      return false;
    }

    await OpenMail.openSpecificMailApp(gmail.name);

    return true;
  } catch (e) {
    log("Error occured: $e");
    return false;
  }
}}