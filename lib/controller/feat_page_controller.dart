import 'dart:convert';

import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:project_pas/models/team_model.dart';
import 'package:http/http.dart' as http;

class PasFeatController extends GetxController {
  var isLoading = false.obs;

  var premierLeagueModel = Rxn<PremierLeagueModel>();

  @override
  void onInit() {
    super.onInit();
    getTeams();
  }

  void getTeams() async {
    try {
      isLoading.value = true;
      final url = Uri.parse(
        "https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League",
      );

      final response = await http.get(url);

      isLoading.value = false;
      if (response.statusCode == 200) {
        premierLeagueModel.value =
            PremierLeagueModel.fromJson(jsonDecode(response.body));
      } else {
        Get.snackbar("error", "cek koneksi internet anda");
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("gagal", e.toString());
    }
  }
}