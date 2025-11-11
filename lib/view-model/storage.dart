import 'package:shared_preferences/shared_preferences.dart';

class SimpleStorage {
  static String titleKey = 'titleKey';
  static String addressKey = 'addressKey';

  static Future<void> loadSaveData(List<String> title, address) async {
    final pref = await SharedPreferences.getInstance();
    pref.setStringList(titleKey, title);
    pref.setStringList(addressKey, address);
  }

  static Future<Map<String, List<String>>> loadHomeData() async {
    final pref = await SharedPreferences.getInstance();
    final titles = pref.getStringList(titleKey) ?? [];
    final addresses = pref.getStringList(addressKey) ?? [];

    return {"titles": titles, "addresses": addresses};
  }
}
