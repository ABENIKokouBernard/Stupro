import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class ApiConfig {
  static String get baseUrl {
    if (kIsWeb) {
      // Flutter Web utilise le serveur local directement
      return "http://127.0.0.1:8000/api";
    } else if (Platform.isAndroid) {
      // Pour Android Emulator → utilise l'alias 10.0.2.2
      return "http://10.0.2.2:8000/api";
    } else if (Platform.isIOS) {
      // iOS Simulator accède directement
      return "http://127.0.0.1:8000/api";
    } else {
      // Pour device réel → mets ton IP locale
      return "http://192.168.1.15:8000/api"; // <-- adapte avec ton IP réseau
    }
  }
}
