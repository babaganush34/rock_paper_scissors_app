import 'package:shared_preferences/shared_preferences.dart';

void setCounts() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  await prefs.setInt('bot', 0);
}
